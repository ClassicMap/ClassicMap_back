use std::{env, path::PathBuf};
use ClassicMap_back::{
    db,
    loader_cli::{emit_error, emit_report, value_after},
    media_file_loader::{
        MediaFileLoadOptions, MediaFileLoader, DEFAULT_MAX_FILE_SIZE_BYTES,
        DEFAULT_MAX_TIMELINE_OFFSET_MS,
    },
};

#[derive(Debug)]
struct CliOptions {
    load: MediaFileLoadOptions,
    json_report: Option<PathBuf>,
}

fn parse_number<T: std::str::FromStr>(raw: &str, option: &str) -> Result<T, String> {
    raw.parse::<T>()
        .map_err(|_| format!("{option} 은 0 이상의 정수여야 함: {raw}"))
}

fn parse_args(args: &[String]) -> Result<Option<CliOptions>, String> {
    let mut input_path = None;
    let mut dry_run = false;
    let mut limit = None;
    let mut run_id = None;
    let mut json_report = None;
    let mut publish = false;
    let mut public_base_url = env::var("MEDIA_PUBLIC_BASE_URL").ok();
    let mut max_file_size_bytes = DEFAULT_MAX_FILE_SIZE_BYTES;
    let mut max_timeline_offset_ms = DEFAULT_MAX_TIMELINE_OFFSET_MS;
    let mut allow_unwarmed = false;
    let mut index = 0;

    while index < args.len() {
        match args[index].as_str() {
            "--input" => {
                input_path = Some(PathBuf::from(value_after(args, index, "--input")?));
                index += 2;
            }
            "--public-base-url" => {
                public_base_url = Some(value_after(args, index, "--public-base-url")?);
                index += 2;
            }
            "--max-file-size-bytes" => {
                let raw = value_after(args, index, "--max-file-size-bytes")?;
                max_file_size_bytes = parse_number(&raw, "--max-file-size-bytes")?;
                if max_file_size_bytes == 0 {
                    return Err("--max-file-size-bytes 는 1 이상이어야 함".to_string());
                }
                index += 2;
            }
            "--max-timeline-offset-ms" => {
                let raw = value_after(args, index, "--max-timeline-offset-ms")?;
                max_timeline_offset_ms = parse_number(&raw, "--max-timeline-offset-ms")?;
                index += 2;
            }
            "--limit" => {
                let raw = value_after(args, index, "--limit")?;
                limit = Some(parse_number(&raw, "--limit")?);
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
            "--dry-run" => {
                dry_run = true;
                index += 1;
            }
            "--publish" => {
                publish = true;
                index += 1;
            }
            "--allow-unwarmed" => {
                allow_unwarmed = true;
                index += 1;
            }
            // 같은 입력을 다시 넣으면 이미 넣은 줄은 바뀌지 않으므로 이어 넣기는 다시 돌리는 것과 같다
            "--resume" => index += 1,
            "--help" => return Ok(None),
            value => return Err(format!("지원하지 않는 옵션임: {value}")),
        }
    }

    let input_path = input_path.ok_or_else(|| "--input 경로가 필요함".to_string())?;
    let public_base_url = public_base_url
        .filter(|value| !value.trim().is_empty())
        .ok_or_else(|| "--public-base-url(또는 MEDIA_PUBLIC_BASE_URL)이 필요함".to_string())?;
    Ok(Some(CliOptions {
        load: MediaFileLoadOptions {
            input_path,
            dry_run,
            limit,
            run_id,
            publish,
            public_base_url,
            max_file_size_bytes,
            max_timeline_offset_ms,
            allow_unwarmed,
        },
        json_report,
    }))
}

fn print_help() {
    println!(
        "사용법:\n  load_media_files --input <media-files.jsonl> --public-base-url <https://…/clips/media> [옵션]\n\n옵션:\n  --publish                        PUBLISHED·지금 파일로 올리고 같은 원본의 다른 지금 파일은 내림\n  --max-file-size-bytes <n>        파일 크기 상한(기본 {DEFAULT_MAX_FILE_SIZE_BYTES}, 512MiB)\n  --max-timeline-offset-ms <n>     공개할 때 시간축 어긋남 허용 오차(기본 {DEFAULT_MAX_TIMELINE_OFFSET_MS})\n  --allow-unwarmed                 데우기 기록(warmedAt) 없이도 공개\n  --dry-run                        DB 검증까지 하고 쓰지 않음\n  --limit <n>                      입력이 n줄을 넘으면 적재하지 않음\n  --run-id <id>                    보고서에 남길 실행 id\n  --resume                         다시 돌려도 결과가 같아 따로 하는 일이 없음\n  --json-report <path>             구조화 JSON 보고서 파일\n  --help                           도움말\n\n환경변수:\n  DATABASE_URL (또는 MYSQL_HOST·MYSQL_PASSWORD), MEDIA_PUBLIC_BASE_URL"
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

    let pool = match db::connect_pool().await {
        Ok(pool) => pool,
        Err(error) => emit_error(
            "DATABASE_CONNECTION_ERROR",
            format!("데이터베이스 연결 오류: {error}"),
            None,
            3,
            options.json_report.as_ref(),
        ),
    };
    match MediaFileLoader::load(&pool, &options.load).await {
        Ok(report) => emit_report(&report, options.json_report.as_ref()),
        Err(error) => emit_error(
            error.code(),
            error.to_string(),
            error.line(),
            error.exit_code(),
            options.json_report.as_ref(),
        ),
    }
}

#[cfg(test)]
mod tests {
    use super::parse_args;

    #[test]
    fn options_are_parsed() {
        let args = [
            "--input",
            "media-files.jsonl",
            "--public-base-url",
            "https://media.example.test/classicmap/clips/media",
            "--publish",
            "--max-file-size-bytes",
            "700000000",
            "--max-timeline-offset-ms",
            "80",
            "--dry-run",
            "--run-id",
            "media-2026-12-04",
            "--resume",
        ]
        .map(String::from);
        let options = parse_args(&args).expect("옵션").expect("실행 옵션");
        assert!(options.load.publish);
        assert!(options.load.dry_run);
        assert_eq!(options.load.max_file_size_bytes, 700_000_000);
        assert_eq!(options.load.max_timeline_offset_ms, 80);
    }

    #[test]
    fn input_is_required_and_unknown_option_rejected() {
        assert!(parse_args(&["--dry-run".to_string()]).is_err());
        assert!(parse_args(&["--unknown".to_string()]).is_err());
    }
}
