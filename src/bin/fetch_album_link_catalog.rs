//! 연결 파일이 가리키는 애플 앨범을 애플뮤직 카탈로그 API 로 받아 스냅숏(JSONL)과 SHA-256 manifest 로 남긴다.
//! 애플뮤직 키(APPLE_MUSIC_*)가 있는 곳에서 돈다. DB 에는 쓰지 않는다(--include-approved 일 때 읽기만 한다).

use serde::Serialize;
use std::{collections::BTreeSet, env, fs, path::PathBuf};
use ClassicMap_back::{
    album_link::catalog::{fetch_line, sha256_hex, CatalogLine, CatalogManifest},
    album_link_loader::{manifest_path, parse_records},
    db,
    loader_cli::{emit_error, emit_report, value_after, write_report},
    recording::apple_music::{AppleMusicClient, AppleMusicConfig},
};

#[derive(Debug)]
struct CliOptions {
    input_path: PathBuf,
    out_path: PathBuf,
    include_approved: bool,
    dry_run: bool,
    resume: bool,
    limit: Option<usize>,
    run_id: Option<String>,
    json_report: Option<PathBuf>,
}

#[derive(Debug, Serialize)]
#[serde(rename_all = "camelCase")]
struct FetchReport {
    status: &'static str,
    input_path: String,
    out_path: String,
    dry_run: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    run_id: Option<String>,
    album_count: usize,
    reused: usize,
    fetched: usize,
    not_found: Vec<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    sha256: Option<String>,
}

fn parse_args(args: &[String]) -> Result<Option<CliOptions>, String> {
    let mut input_path = None;
    let mut out_path = None;
    let mut include_approved = false;
    let mut dry_run = false;
    let mut resume = false;
    let mut limit = None;
    let mut run_id = None;
    let mut json_report = None;
    let mut index = 0;
    while index < args.len() {
        match args[index].as_str() {
            "--input" => {
                input_path = Some(PathBuf::from(value_after(args, index, "--input")?));
                index += 2;
            }
            "--out" => {
                out_path = Some(PathBuf::from(value_after(args, index, "--out")?));
                index += 2;
            }
            "--limit" => {
                let raw = value_after(args, index, "--limit")?;
                limit = Some(
                    raw.parse::<usize>()
                        .map_err(|_| format!("--limit 은 0 이상의 정수여야 함: {raw}"))?,
                );
                index += 2;
            }
            "--run-id" => {
                run_id = Some(value_after(args, index, "--run-id")?);
                index += 2;
            }
            "--json-report" => {
                json_report = Some(PathBuf::from(value_after(args, index, "--json-report")?));
                index += 2;
            }
            "--include-approved" => {
                include_approved = true;
                index += 1;
            }
            "--dry-run" => {
                dry_run = true;
                index += 1;
            }
            "--resume" => {
                resume = true;
                index += 1;
            }
            "--help" => return Ok(None),
            value => return Err(format!("지원하지 않는 옵션임: {value}")),
        }
    }
    Ok(Some(CliOptions {
        input_path: input_path.ok_or_else(|| "--input 경로가 필요함".to_string())?,
        out_path: out_path.ok_or_else(|| "--out 경로가 필요함".to_string())?,
        include_approved,
        dry_run,
        resume,
        limit,
        run_id,
        json_report,
    }))
}

fn print_help() {
    println!(
        "사용법:\n  fetch_album_link_catalog --input <links.jsonl> --out <catalog.jsonl> [옵션]\n\n\
         옵션:\n  --include-approved       DB 에서 앨범을 기다리는 APPROVED 연결의 앨범도 받음(읽기만)\n  --dry-run                받을 앨범 수만 셈(API 를 부르지 않음)\n  --resume                 이미 받은 스냅숏 줄은 두고 빠진 앨범만 받음\n  --limit <n>              받을 앨범이 n장을 넘으면 받지 않음\n  --run-id <id>            manifest·보고서에 남길 실행 id\n  --json-report <path>     구조화 JSON 보고서 파일\n  --help                   도움말\n\n환경변수:\n  APPLE_MUSIC_PRIVATE_KEY·APPLE_MUSIC_KEY_ID·APPLE_MUSIC_TEAM_KEY(·APPLE_MUSIC_STOREFRONT)\n  --include-approved 면 DATABASE_URL"
    );
}

#[tokio::main]
async fn main() {
    let args = env::args().skip(1).collect::<Vec<_>>();
    let options = match parse_args(&args) {
        Ok(Some(options)) => options,
        Ok(None) => {
            print_help();
            return;
        }
        Err(error) => emit_error("INVALID_ARGUMENT", error, None, 2, None),
    };
    let report_path = options.json_report.as_ref();
    let text = fs::read_to_string(&options.input_path).unwrap_or_else(|error| {
        emit_error(
            "INPUT_READ_ERROR",
            format!("입력을 읽을 수 없음: {error}"),
            None,
            2,
            report_path,
        )
    });
    let records = parse_records(&text, None).unwrap_or_else(|error| {
        emit_error(
            error.code(),
            error.to_string(),
            error.line(),
            2,
            report_path,
        )
    });
    let mut album_ids: BTreeSet<String> = records
        .into_iter()
        .map(|(_, record)| record.apple_album_id)
        .collect();
    if options.include_approved {
        let pool = db::connect_pool().await.unwrap_or_else(|error| {
            emit_error(
                "DATABASE_CONNECTION_ERROR",
                format!("데이터베이스 연결 오류: {error}"),
                None,
                3,
                report_path,
            )
        });
        let approved = sqlx::query_scalar::<_, String>(
            "SELECT DISTINCT CAST(apple_album_id AS CHAR CHARACTER SET utf8mb4)
             FROM performance_source_album_links WHERE link_status = 'APPROVED'",
        )
        .fetch_all(&pool)
        .await
        .unwrap_or_else(|error| {
            emit_error("DATABASE_ERROR", error.to_string(), None, 3, report_path)
        });
        album_ids.extend(approved);
    }
    if let Some(limit) = options.limit {
        if album_ids.len() > limit {
            emit_error(
                "LIMIT_EXCEEDED",
                format!("받을 앨범 {}장이 --limit {limit} 을 넘음", album_ids.len()),
                None,
                2,
                report_path,
            );
        }
    }

    // 스냅숏은 한 번 쓰면 바꾸지 않는다. 이어 받기는 받은 줄을 그대로 두고 빠진 것만 더해 새로 쓴다
    let mut kept: Vec<CatalogLine> = Vec::new();
    if options.out_path.exists() {
        if !options.resume {
            emit_error(
                "OUTPUT_EXISTS",
                format!(
                    "{} 가 이미 있음(이어 받으려면 --resume)",
                    options.out_path.display()
                ),
                None,
                2,
                report_path,
            );
        }
        let existing = fs::read_to_string(&options.out_path).unwrap_or_else(|error| {
            emit_error("OUTPUT_READ_ERROR", error.to_string(), None, 2, report_path)
        });
        for (index, line) in existing.lines().enumerate() {
            if line.trim().is_empty() {
                continue;
            }
            let parsed: CatalogLine = serde_json::from_str(line).unwrap_or_else(|error| {
                emit_error(
                    "OUTPUT_READ_ERROR",
                    error.to_string(),
                    Some(index + 1),
                    2,
                    report_path,
                )
            });
            kept.push(parsed);
        }
    }
    let have: BTreeSet<String> = kept
        .iter()
        .map(|line| line.apple_album_id.clone())
        .collect();
    let missing: Vec<String> = album_ids.difference(&have).cloned().collect();

    let mut report = FetchReport {
        status: "succeeded",
        input_path: options.input_path.to_string_lossy().into_owned(),
        out_path: options.out_path.to_string_lossy().into_owned(),
        dry_run: options.dry_run,
        run_id: options.run_id.clone(),
        album_count: album_ids.len(),
        reused: kept.len(),
        fetched: 0,
        not_found: Vec::new(),
        sha256: None,
    };
    if options.dry_run {
        report.fetched = missing.len();
        emit_report(&report, report_path);
        return;
    }

    let config = AppleMusicConfig::from_env().unwrap_or_else(|| {
        emit_error(
            "APPLE_MUSIC_CONFIG_MISSING",
            "APPLE_MUSIC_PRIVATE_KEY·APPLE_MUSIC_KEY_ID·APPLE_MUSIC_TEAM_KEY 가 필요함".to_string(),
            None,
            2,
            report_path,
        )
    });
    let client = AppleMusicClient::new(config).unwrap_or_else(|error| {
        emit_error("APPLE_MUSIC_CONFIG_INVALID", error, None, 2, report_path)
    });
    let fetched_at = chrono::Utc::now().to_rfc3339_opts(chrono::SecondsFormat::Secs, true);
    for album_id in &missing {
        let line = fetch_line(&client, album_id, &fetched_at)
            .await
            .unwrap_or_else(|error| emit_error("APPLE_MUSIC_ERROR", error, None, 3, report_path));
        if !line.found {
            report.not_found.push(album_id.clone());
        }
        kept.push(line);
        report.fetched += 1;
    }
    kept.sort_by(|a, b| a.apple_album_id.cmp(&b.apple_album_id));

    let text = kept
        .iter()
        .map(|line| serde_json::to_string(line).unwrap_or_default())
        .collect::<Vec<_>>()
        .join("\n");
    let bytes = format!("{text}\n").into_bytes();
    let sha256 = sha256_hex(&bytes);
    let temporary = options.out_path.with_extension("jsonl.tmp");
    if let Err(error) =
        fs::write(&temporary, &bytes).and_then(|_| fs::rename(&temporary, &options.out_path))
    {
        emit_error(
            "OUTPUT_WRITE_ERROR",
            error.to_string(),
            None,
            3,
            report_path,
        );
    }
    let manifest = CatalogManifest {
        file: options
            .out_path
            .file_name()
            .map(|name| name.to_string_lossy().into_owned())
            .unwrap_or_default(),
        sha256: sha256.clone(),
        album_count: kept.len(),
        found_count: kept.iter().filter(|line| line.found).count(),
        storefront: client.storefront().to_string(),
        run_id: options.run_id.clone(),
        created_at: fetched_at,
    };
    let manifest_json = serde_json::to_string_pretty(&manifest).unwrap_or_default();
    if let Err(error) = write_report(Some(&manifest_path(&options.out_path)), &manifest_json) {
        emit_error("MANIFEST_WRITE_ERROR", error, None, 3, report_path);
    }
    report.sha256 = Some(sha256);
    emit_report(&report, report_path);
}

#[cfg(test)]
mod tests {
    use super::parse_args;

    #[test]
    fn options_are_parsed() {
        let args = [
            "--input",
            "links.jsonl",
            "--out",
            "catalog.jsonl",
            "--include-approved",
            "--resume",
            "--limit",
            "80",
        ]
        .map(String::from);
        let options = parse_args(&args).expect("옵션").expect("실행 옵션");
        assert!(options.include_approved && options.resume && !options.dry_run);
        assert_eq!(options.limit, Some(80));
    }

    #[test]
    fn input_and_out_are_required() {
        assert!(parse_args(&["--input".to_string(), "a".to_string()]).is_err());
        assert!(parse_args(&["--out".to_string(), "a".to_string()]).is_err());
    }
}
