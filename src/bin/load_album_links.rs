use std::{env, path::PathBuf};
use ClassicMap_back::{
    album_link_loader::{AlbumLinkLoadOptions, AlbumLinkLoader},
    db,
    loader_cli::{emit_error, emit_report, value_after},
};

#[derive(Debug)]
struct CliOptions {
    load: AlbumLinkLoadOptions,
    json_report: Option<PathBuf>,
}

fn parse_args(args: &[String]) -> Result<Option<CliOptions>, String> {
    let mut input_path = None;
    let mut catalog_path = None;
    let mut dry_run = false;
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
            "--catalog" => {
                catalog_path = Some(PathBuf::from(value_after(args, index, "--catalog")?));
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
            "--dry-run" => {
                dry_run = true;
                index += 1;
            }
            // 같은 입력을 다시 넣으면 이미 넣은 줄은 바뀌지 않으므로 이어 넣기는 다시 돌리는 것과 같다
            "--resume" => index += 1,
            "--help" => return Ok(None),
            value => return Err(format!("지원하지 않는 옵션임: {value}")),
        }
    }

    let input_path = input_path.ok_or_else(|| "--input 경로가 필요함".to_string())?;
    Ok(Some(CliOptions {
        load: AlbumLinkLoadOptions {
            input_path,
            catalog_path,
            dry_run,
            limit,
            run_id,
        },
        json_report,
    }))
}

fn print_help() {
    println!(
        "사용법:\n  load_album_links --input <links.jsonl> [--catalog <catalog.jsonl>] [옵션]\n\n\
         비교 영상 → 애플뮤직 앨범·트랙 연결을 넣는다. --catalog 는 fetch_album_link_catalog 가 만든\n\
         스냅숏이고 옆에 <catalog.jsonl>.manifest.json 이 있어야 한다. 없으면 DB 에 있는 앨범으로만 잇는다.\n\n\
         옵션:\n  --dry-run                DB 검증까지 하고 쓰지 않음\n  --limit <n>              입력이 n줄을 넘으면 적재하지 않음\n  --run-id <id>            보고서에 남길 실행 id\n  --resume                 다시 돌려도 결과가 같아 따로 하는 일이 없음\n  --json-report <path>     구조화 JSON 보고서 파일\n  --help                   도움말\n\n환경변수:\n  DATABASE_URL (또는 MYSQL_HOST·MYSQL_PASSWORD)"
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
    match AlbumLinkLoader::load(&pool, &options.load).await {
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
            "links.jsonl",
            "--catalog",
            "catalog.jsonl",
            "--dry-run",
            "--limit",
            "300",
            "--run-id",
            "album-links-2026-12-15",
            "--resume",
        ]
        .map(String::from);
        let options = parse_args(&args).expect("옵션").expect("실행 옵션");
        assert!(options.load.dry_run);
        assert_eq!(options.load.limit, Some(300));
        assert!(options.load.catalog_path.is_some());
    }

    #[test]
    fn input_is_required_and_unknown_option_rejected() {
        assert!(parse_args(&["--dry-run".to_string()]).is_err());
        assert!(parse_args(&["--unknown".to_string()]).is_err());
        assert!(parse_args(&["--input".to_string(), "--dry-run".to_string()]).is_err());
    }
}
