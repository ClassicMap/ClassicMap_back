use std::{env, path::PathBuf};
use ClassicMap_back::{
    db,
    loader_cli::{emit_error, emit_report, value_after},
    performance_retirement::{PerformanceRetirement, RetirementOptions},
};

#[derive(Debug)]
struct CliOptions {
    run: RetirementOptions,
    json_report: Option<PathBuf>,
}

fn parse_args(args: &[String]) -> Result<Option<CliOptions>, String> {
    let mut input_path = None;
    let mut dry_run = false;
    let mut limit = None;
    let mut run_id = None;
    let mut json_report = None;
    let mut allow_editor_lock_override = false;
    let mut index = 0;

    while index < args.len() {
        match args[index].as_str() {
            option @ ("--manifest" | "--input") => {
                input_path = Some(PathBuf::from(value_after(args, index, option)?));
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
            "--allow-editor-lock-override" => {
                allow_editor_lock_override = true;
                index += 1;
            }
            // 이미 같은 값으로 퇴역한 연주는 바꾸지 않으므로 이어 하기는 다시 돌리는 것과 같다
            "--resume" => index += 1,
            "--help" => return Ok(None),
            value => return Err(format!("지원하지 않는 옵션임: {value}")),
        }
    }

    let input_path = input_path.ok_or_else(|| "--manifest 경로가 필요함".to_string())?;
    Ok(Some(CliOptions {
        run: RetirementOptions {
            input_path,
            dry_run,
            limit,
            run_id,
            allow_editor_lock_override,
        },
        json_report,
    }))
}

fn print_help() {
    println!(
        "사용법:\n  retire_performances --manifest <retire.jsonl> [옵션]\n\n한 줄: {{\"performanceId\":96,\"sectorId\":40,\"reason\":\"performer_swap\",\"supersededByPerformanceId\":1200}}\n  reason: performer_swap | source_dead | source_replaced\n  수동 데이터(origin=manual, editor_locked)는 줄의 \"overrideEditorLock\": true 와 --allow-editor-lock-override 가 둘 다 있어야 내림\n퇴역 전 3명 이상이던 구간의 공개 주 연주자가 3명 미만이 되면 전체를 되돌리고 종료 코드 2.\n\n옵션:\n  --dry-run                DB 검증까지 하고 쓰지 않음\n  --allow-editor-lock-override  overrideEditorLock 이 적힌 수동 데이터 줄을 내림\n  --limit <n>              입력이 n줄을 넘으면 적용하지 않음\n  --run-id <id>            보고서에 남길 실행 id\n  --resume                 다시 돌려도 결과가 같아 따로 하는 일이 없음\n  --json-report <path>     구조화 JSON 보고서 파일\n  --help                   도움말\n\n환경변수:\n  DATABASE_URL (또는 MYSQL_HOST·MYSQL_PASSWORD)"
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
    match PerformanceRetirement::run(&pool, &options.run).await {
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
            "--manifest",
            "retire.jsonl",
            "--dry-run",
            "--run-id",
            "retire-2026-12-04",
            "--resume",
            "--allow-editor-lock-override",
        ]
        .map(String::from);
        let options = parse_args(&args).expect("옵션").expect("실행 옵션");
        assert!(options.run.dry_run);
        assert!(options.run.allow_editor_lock_override);
        assert_eq!(options.run.run_id.as_deref(), Some("retire-2026-12-04"));
        let input = ["--input", "retire.jsonl"].map(String::from);
        assert!(parse_args(&input).expect("옵션").is_some());
    }

    #[test]
    fn manifest_is_required_and_unknown_option_rejected() {
        assert!(parse_args(&["--dry-run".to_string()]).is_err());
        assert!(parse_args(&["--unknown".to_string()]).is_err());
    }
}
