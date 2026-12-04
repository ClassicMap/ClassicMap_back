use std::{env, fs, path::PathBuf, process};
use ClassicMap_back::{
    clip_storage_audit::{audit, available_bytes, default_cache_dir, load_db_clips, scan_cache},
    db,
};

const DEFAULT_MIN_FREE_GB: f64 = 100.0;

#[derive(Debug)]
struct CliOptions {
    cache_dir: PathBuf,
    min_free_bytes: u64,
    json_report: Option<PathBuf>,
    fail_on_findings: bool,
}

fn value_after(args: &[String], index: usize, option: &str) -> Result<String, String> {
    args.get(index + 1)
        .filter(|value| !value.starts_with("--"))
        .cloned()
        .ok_or_else(|| format!("{option} 값이 필요함"))
}

fn parse_args(args: &[String]) -> Result<Option<CliOptions>, String> {
    let mut options = CliOptions {
        cache_dir: default_cache_dir(),
        min_free_bytes: (DEFAULT_MIN_FREE_GB * 1e9) as u64,
        json_report: None,
        fail_on_findings: false,
    };
    let mut index = 0;
    while index < args.len() {
        match args[index].as_str() {
            "--cache-dir" => {
                options.cache_dir = PathBuf::from(value_after(args, index, "--cache-dir")?);
                index += 2;
            }
            "--min-free-gb" => {
                let raw = value_after(args, index, "--min-free-gb")?;
                let gigabytes = raw
                    .parse::<f64>()
                    .ok()
                    .filter(|value| value.is_finite() && *value >= 0.0)
                    .ok_or_else(|| format!("--min-free-gb 는 0 이상의 수여야 함: {raw}"))?;
                options.min_free_bytes = (gigabytes * 1e9) as u64;
                index += 2;
            }
            "--json-report" => {
                options.json_report =
                    Some(PathBuf::from(value_after(args, index, "--json-report")?));
                index += 2;
            }
            "--fail-on-findings" => {
                options.fail_on_findings = true;
                index += 1;
            }
            "--help" => return Ok(None),
            value => return Err(format!("지원하지 않는 옵션임: {value}")),
        }
    }
    Ok(Some(options))
}

fn print_help() {
    println!(
        "사용법:\n  audit_clip_storage [옵션]\n\n클립 저장소 파일과 clip_assets 행을 맞대 본다. 파일과 DB 를 읽기만 한다.\n\n옵션:\n  --cache-dir <path>       클리퍼 캐시(기본 CLIP_CACHE_DIR 또는 /var/cache/classicmap-video-clips)\n  --min-free-gb <n>        남은 공간이 이보다 적으면 low_disk(기본 {DEFAULT_MIN_FREE_GB})\n  --json-report <path>     JSON 보고서 파일\n  --fail-on-findings       어긋남이나 low_disk 가 있으면 종료 코드 1\n  --help                   도움말\n\n환경변수:\n  DATABASE_URL (또는 MYSQL_HOST·MYSQL_PASSWORD)"
    );
}

fn fail(message: String, exit_code: i32) -> ! {
    eprintln!("{{\"status\":\"failed\",\"error\":{message:?}}}");
    process::exit(exit_code);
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
        Err(error) => fail(error, 2),
    };

    let listing = scan_cache(&options.cache_dir).unwrap_or_else(|error| {
        fail(
            format!("캐시를 읽지 못함 {}: {error}", options.cache_dir.display()),
            3,
        )
    });
    let pool = db::connect_pool()
        .await
        .unwrap_or_else(|error| fail(format!("데이터베이스 연결 오류: {error}"), 3));
    let rows = load_db_clips(&pool)
        .await
        .unwrap_or_else(|error| fail(format!("clip_assets 조회 오류: {error}"), 3));
    let report = audit(
        &options.cache_dir,
        &rows,
        &listing,
        available_bytes(&options.cache_dir),
        options.min_free_bytes,
    );

    let json = serde_json::to_string_pretty(&report).unwrap_or_else(|_| "{}".to_string());
    if let Some(path) = &options.json_report {
        if let Err(error) = fs::write(path, format!("{json}\n")) {
            fail(format!("보고서를 쓸 수 없음: {error}"), 3);
        }
    }
    println!("{json}");
    if options.fail_on_findings && report.status != "ok" {
        process::exit(1);
    }
}

#[cfg(test)]
mod tests {
    use super::parse_args;

    #[test]
    fn options_are_parsed() {
        let args = [
            "--cache-dir",
            "/c",
            "--min-free-gb",
            "50",
            "--fail-on-findings",
        ]
        .map(String::from);
        let options = parse_args(&args).expect("옵션").expect("실행 옵션");
        assert_eq!(options.cache_dir.to_str(), Some("/c"));
        assert_eq!(options.min_free_bytes, 50_000_000_000);
        assert!(options.fail_on_findings);
    }

    #[test]
    fn unknown_option_is_rejected() {
        assert!(parse_args(&["--unknown".to_string()]).is_err());
        assert!(parse_args(&["--min-free-gb".to_string(), "-1".to_string()]).is_err());
    }
}
