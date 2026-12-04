use serde::Serialize;
use std::{env, fs, path::PathBuf, process, time::Duration};
use ClassicMap_back::{
    clip_storage_audit::{
        audit, available_bytes, default_cache_dir, load_db_clips, now_epoch, parse_allowlist,
        scan_cache, summary_lines, AuditOptions, AuditReport, BUILTIN_ALLOWLIST,
    },
    db,
};

const DEFAULT_MIN_FREE_GB: f64 = 100.0;
const DEFAULT_RECENT_HOURS: f64 = 24.0;
const DEFAULT_ORPHAN_GRACE_DAYS: f64 = 7.0;
/// 맥미니 ops_notify 와 같은 Slack #ops 웹훅(secret/gonghunt-web)
const OPS_WEBHOOK_ENV: &str = "OPS_ALERT_SLACK_WEBHOOK_URL";

#[derive(Debug)]
struct CliOptions {
    cache_dir: PathBuf,
    min_free_bytes: u64,
    recent_secs: i64,
    orphan_grace_secs: i64,
    allowlist_path: Option<PathBuf>,
    json_report: Option<PathBuf>,
    fail_on_findings: bool,
}

#[derive(Debug, Serialize)]
struct FailureReport<'a> {
    status: &'static str,
    error: &'a str,
}

fn value_after(args: &[String], index: usize, option: &str) -> Result<String, String> {
    args.get(index + 1)
        .filter(|value| !value.starts_with("--"))
        .cloned()
        .ok_or_else(|| format!("{option} 값이 필요함"))
}

fn non_negative(raw: &str, option: &str) -> Result<f64, String> {
    raw.parse::<f64>()
        .ok()
        .filter(|value| value.is_finite() && *value >= 0.0)
        .ok_or_else(|| format!("{option} 는 0 이상의 수여야 함: {raw}"))
}

fn parse_args(args: &[String]) -> Result<Option<CliOptions>, String> {
    let mut options = CliOptions {
        cache_dir: default_cache_dir(),
        min_free_bytes: (DEFAULT_MIN_FREE_GB * 1e9) as u64,
        recent_secs: (DEFAULT_RECENT_HOURS * 3600.0) as i64,
        orphan_grace_secs: (DEFAULT_ORPHAN_GRACE_DAYS * 86_400.0) as i64,
        allowlist_path: None,
        json_report: None,
        fail_on_findings: false,
    };
    let mut index = 0;
    while index < args.len() {
        let option = args[index].as_str();
        match option {
            "--cache-dir" => {
                options.cache_dir = PathBuf::from(value_after(args, index, option)?);
                index += 2;
            }
            "--min-free-gb" => {
                let gigabytes = non_negative(&value_after(args, index, option)?, option)?;
                options.min_free_bytes = (gigabytes * 1e9) as u64;
                index += 2;
            }
            "--recent-hours" => {
                let hours = non_negative(&value_after(args, index, option)?, option)?;
                options.recent_secs = (hours * 3600.0) as i64;
                index += 2;
            }
            "--orphan-grace-days" => {
                let days = non_negative(&value_after(args, index, option)?, option)?;
                options.orphan_grace_secs = (days * 86_400.0) as i64;
                index += 2;
            }
            "--allowlist" => {
                options.allowlist_path = Some(PathBuf::from(value_after(args, index, option)?));
                index += 2;
            }
            "--json-report" => {
                options.json_report = Some(PathBuf::from(value_after(args, index, option)?));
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
        "사용법:\n  audit_clip_storage [옵션]\n\n클립 저장소 파일과 clip_assets 행을 맞대 본다. 파일과 DB 를 읽기만 한다.\n\n옵션:\n  --cache-dir <path>         클리퍼 캐시(기본 CLIP_CACHE_DIR 또는 /var/cache/classicmap-video-clips)\n  --min-free-gb <n>          남은 공간이 이보다 적으면 lowDisk(기본 {DEFAULT_MIN_FREE_GB})\n  --recent-hours <n>         이 안에 바뀐 행·파일은 어긋남에서 뺌(기본 {DEFAULT_RECENT_HOURS})\n  --orphan-grace-days <n>    행 없는 파일은 이보다 오래돼야 어긋남(기본 {DEFAULT_ORPHAN_GRACE_DAYS})\n  --allowlist <path>         내장 허용 목록에 더할 클립 키 파일(한 줄에 하나, # 주석)\n  --json-report <path>       JSON 보고서 파일\n  --fail-on-findings         어긋남·lowDisk·diskUnknown 이 있으면 종료 코드 1\n  --help                     도움말\n\n환경변수:\n  DATABASE_URL (또는 MYSQL_HOST·MYSQL_PASSWORD)\n  {OPS_WEBHOOK_ENV} (있으면 실패할 때 Slack #ops 로 알림)"
    );
}

async fn notify_ops(text: String) {
    let Some(url) = env::var(OPS_WEBHOOK_ENV)
        .ok()
        .map(|value| value.trim().to_string())
        .filter(|value| !value.is_empty())
    else {
        return;
    };
    let client = match reqwest::Client::builder()
        .timeout(Duration::from_secs(10))
        .build()
    {
        Ok(client) => client,
        Err(error) => {
            eprintln!("Slack 알림 준비 실패: {error}");
            return;
        }
    };
    // 웹훅 주소는 로그에 남기지 않는다.
    match client
        .post(url)
        .json(&serde_json::json!({ "text": text }))
        .send()
        .await
    {
        Ok(response) if response.status().is_success() => {}
        Ok(response) => eprintln!("Slack 알림 실패: status {}", response.status()),
        Err(error) => eprintln!("Slack 알림 실패: {}", error.without_url()),
    }
}

async fn fail(message: String, exit_code: i32) -> ! {
    let json = serde_json::to_string(&FailureReport {
        status: "failed",
        error: &message,
    })
    .unwrap_or_else(|_| "{\"status\":\"failed\"}".to_string());
    eprintln!("{json}");
    notify_ops(format!(
        "*[critical] 클립 저장소 대조 실패*\n원인: {message}"
    ))
    .await;
    process::exit(exit_code);
}

async fn run(options: &CliOptions) -> Result<AuditReport, String> {
    let mut allowlist = parse_allowlist(BUILTIN_ALLOWLIST);
    if let Some(path) = &options.allowlist_path {
        let text = fs::read_to_string(path)
            .map_err(|error| format!("허용 목록을 읽지 못함 {}: {error}", path.display()))?;
        allowlist.extend(parse_allowlist(&text));
    }

    // DB 를 먼저 읽는다. 그 뒤에 생긴 파일은 최근 창이나 유예 기간에 들어 어긋남에서 빠진다.
    let pool = db::connect_pool()
        .await
        .map_err(|error| format!("데이터베이스 연결 오류: {error}"))?;
    let rows = load_db_clips(&pool)
        .await
        .map_err(|error| format!("clip_assets 조회 오류: {error}"))?;
    let listing = scan_cache(&options.cache_dir)
        .map_err(|error| format!("캐시를 읽지 못함 {}: {error}", options.cache_dir.display()))?;

    Ok(audit(
        &options.cache_dir,
        &rows,
        &listing,
        available_bytes(&options.cache_dir),
        &AuditOptions {
            now_epoch: now_epoch(),
            recent_secs: options.recent_secs,
            orphan_grace_secs: options.orphan_grace_secs,
            min_free_bytes: options.min_free_bytes,
            allowlist,
        },
    ))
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
        Err(error) => fail(error, 2).await,
    };

    let report = match run(&options).await {
        Ok(report) => report,
        Err(error) => fail(error, 3).await,
    };

    let json = serde_json::to_string_pretty(&report).unwrap_or_else(|_| "{}".to_string());
    if let Some(path) = &options.json_report {
        if let Err(error) = fs::write(path, format!("{json}\n")) {
            fail(format!("보고서를 쓸 수 없음: {error}"), 3).await;
        }
    }
    println!("{json}");
    if report.status != "ok" {
        notify_ops(format!(
            "*[warning] 클립 저장소 대조에서 어긋남*\n{}\n자세히: kubectl -n homeserver logs job/<clip-storage-audit 실행>",
            summary_lines(&report).join("\n")
        ))
        .await;
        if options.fail_on_findings {
            process::exit(1);
        }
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
            "--recent-hours",
            "6",
            "--orphan-grace-days",
            "3",
            "--allowlist",
            "/a.txt",
            "--fail-on-findings",
        ]
        .map(String::from);
        let options = parse_args(&args).expect("옵션").expect("실행 옵션");
        assert_eq!(options.cache_dir.to_str(), Some("/c"));
        assert_eq!(options.min_free_bytes, 50_000_000_000);
        assert_eq!(options.recent_secs, 6 * 3600);
        assert_eq!(options.orphan_grace_secs, 3 * 86_400);
        assert!(options.allowlist_path.is_some());
        assert!(options.fail_on_findings);
    }

    #[test]
    fn unknown_option_is_rejected() {
        assert!(parse_args(&["--unknown".to_string()]).is_err());
        assert!(parse_args(&["--min-free-gb".to_string(), "-1".to_string()]).is_err());
    }
}
