//! 소스 체계 적재기(`load_media_files`, `load_source_segments`, `retire_performances`)가
//! 같이 쓰는 명령줄 도우미. 보고서 모양과 종료 코드는 기존 적재기와 같다
//! (0 성공, 2 입력·계약 오류, 3 DB·보고서 오류).

use serde::Serialize;
use std::{fs, path::PathBuf, process};

#[derive(Debug, Serialize)]
#[serde(rename_all = "camelCase")]
struct ErrorReport<'a> {
    status: &'static str,
    exit_code: i32,
    error: ErrorDetails<'a>,
}

#[derive(Debug, Serialize)]
#[serde(rename_all = "camelCase")]
struct ErrorDetails<'a> {
    code: &'a str,
    message: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    line: Option<usize>,
}

/// `--option value` 의 값을 읽는다. 값 자리에 다른 옵션이 오면 거부한다
pub fn value_after(args: &[String], index: usize, option: &str) -> Result<String, String> {
    args.get(index + 1)
        .filter(|value| !value.starts_with("--"))
        .cloned()
        .ok_or_else(|| format!("{option} 값이 필요함"))
}

/// 보고서를 임시 파일에 쓴 뒤 원자 교체한다. 경로가 없으면 아무것도 하지 않는다
pub fn write_report(path: Option<&PathBuf>, json: &str) -> Result<(), String> {
    if let Some(path) = path {
        let temporary_path = path.with_extension(format!(
            "{}.tmp",
            path.extension()
                .and_then(|extension| extension.to_str())
                .unwrap_or("json")
        ));
        if let Some(parent) = path
            .parent()
            .filter(|parent| !parent.as_os_str().is_empty())
        {
            fs::create_dir_all(parent)
                .map_err(|error| format!("보고서 디렉터리를 만들 수 없음: {error}"))?;
        }
        fs::write(&temporary_path, format!("{json}\n"))
            .map_err(|error| format!("임시 보고서를 쓸 수 없음: {error}"))?;
        fs::rename(&temporary_path, path)
            .map_err(|error| format!("보고서를 원자 교체할 수 없음: {error}"))?;
    }
    Ok(())
}

/// 실패 보고서를 stderr 와 `--json-report` 에 남기고 끝낸다
pub fn emit_error(
    code: &str,
    message: String,
    line: Option<usize>,
    exit_code: i32,
    json_report: Option<&PathBuf>,
) -> ! {
    let report = ErrorReport {
        status: "failed",
        exit_code,
        error: ErrorDetails {
            code,
            message,
            line,
        },
    };
    let json = serde_json::to_string_pretty(&report).unwrap_or_else(|error| {
        format!(
            "{{\"status\":\"failed\",\"exitCode\":3,\"error\":{{\"code\":\"REPORT_SERIALIZATION_ERROR\",\"message\":\"{error}\"}}}}"
        )
    });
    if let Err(error) = write_report(json_report, &json) {
        eprintln!(
            "{{\"status\":\"failed\",\"exitCode\":3,\"error\":{{\"code\":\"REPORT_WRITE_ERROR\",\"message\":{}}}}}",
            serde_json::to_string(&error).unwrap_or_else(|_| "\"report write error\"".to_string())
        );
        process::exit(3);
    }
    eprintln!("{json}");
    process::exit(exit_code);
}

/// 성공 보고서를 stdout 과 `--json-report` 에 남긴다
pub fn emit_report<T: Serialize>(report: &T, json_report: Option<&PathBuf>) {
    let json = match serde_json::to_string_pretty(report) {
        Ok(json) => json,
        Err(error) => emit_error(
            "REPORT_SERIALIZATION_ERROR",
            format!("보고서를 직렬화할 수 없음: {error}"),
            None,
            3,
            json_report,
        ),
    };
    if let Err(error) = write_report(json_report, &json) {
        emit_error("REPORT_WRITE_ERROR", error, None, 3, json_report);
    }
    println!("{json}");
}
