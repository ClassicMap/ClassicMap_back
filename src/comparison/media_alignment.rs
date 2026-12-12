//! 전곡 악장 정렬 지도 응답(`GET /pieces/<id>/media-alignments`).
//!
//! 악장마다 기준 원본 하나가 있고, 다른 원본은 기준 원본 시각마다 같은 지점(원본 ms)을 갖는다.
//! 기준에만 있는 반복이 있으면 지도가 한 번 뒤로 뛰므로 줄지 않는 조각(runs) 여러 개로 보낸다.
//! 기준 원본은 `sources` 에 없다(그대로이므로). 무효 구간 안에서는 화면이 악장 안 비율로 맞춘다.
//!
//! 반복을 화면에서 다루는 규칙(사용자 결정 2026-12-10)
//! - 연주자 바꾸기: 지금 원본 시각을 기준 시각으로 되돌릴 때 그 시각이 여러 조각에 걸리면
//!   (반복 없는 연주의 제시부는 기준의 첫째 판·둘째 판 양쪽에 걸린다) 첫 조각, 곧 첫째 판을 고른다.
//!   그래서 반복 없는 연주에서 반복 있는 연주로 넘기면 첫째 판으로 간다.
//! - 1:1 동시 재생: 한쪽만 반복하면 반복 없는 쪽도 제시부 처음으로 되감아 같이 반복한다.
//!   반복하는 쪽이 둘째 판에 들어서는 기준 시각은 뒤로 뛰는 조각의 `referenceStartMs` 이고,
//!   반복 없는 쪽은 그 조각 첫 점(`positionsMs[0]`)으로 되감는다.
//!
//! 악장 행이 없는 단악장 곡은 작품 전체(WORK 원본 구간)를 한 단위로 맞춘 지도를 `work` 로 낸다(`parts` 는 빈 목록).
//! 모양은 악장 하나와 같고 `partId` 만 없다. 옛 앱은 이 키를 모르고 넘긴다. 지도가 없으면 키가 없다.

use serde::{Deserialize, Serialize};
use sqlx::FromRow;

#[derive(Debug, Clone, PartialEq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaAlignmentSet {
    pub piece_id: i32,
    /// 맞춘 방식(예: `chroma-dtw-chain-v1`). 지도가 하나도 없으면 null
    pub method: Option<String>,
    /// 기준 시각 간격. 지도가 하나도 없으면 null
    pub step_ms: Option<u16>,
    /// 악장 순서대로
    pub parts: Vec<MediaAlignmentPart>,
    /// 단악장 곡의 작품 단위 지도. 없으면 키를 내보내지 않는다
    #[serde(skip_serializing_if = "Option::is_none")]
    pub work: Option<MediaWorkAlignment>,
}

/// 작품 전체 하나의 지도. 기준 원본 자신은 `sources` 에 없다
#[derive(Debug, Clone, PartialEq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaWorkAlignment {
    pub reference_source_id: u64,
    /// 기준 원본의 작품 범위(원본 ms). 기준 원본의 공개 WORK 원본 구간과 같다
    pub reference_start_ms: u32,
    pub reference_end_ms: u32,
    pub sources: Vec<MediaAlignmentSource>,
}

#[derive(Debug, Clone, PartialEq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaAlignmentPart {
    pub part_id: u64,
    pub reference_source_id: u64,
    /// 기준 원본의 이 악장 범위(원본 ms). 기준 원본의 공개 원본 구간과 같다
    pub reference_start_ms: u32,
    pub reference_end_ms: u32,
    pub sources: Vec<MediaAlignmentSource>,
}

#[derive(Debug, Clone, PartialEq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaAlignmentSource {
    pub source_id: u64,
    /// 클수록 덜 맞는다
    pub cost: f64,
    pub runs: Vec<MediaAlignmentRun>,
    pub invalid: Vec<MediaAlignmentGap>,
}

/// `positions_ms[i]` 는 기준 원본 `reference_start_ms + i * stepMs` 와 같은 지점인 이 원본 시각(ms)이다. 줄지 않는다
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaAlignmentRun {
    pub reference_start_ms: u32,
    pub positions_ms: Vec<u32>,
}

/// 지도를 믿지 않는 기준 구간(기준 원본 ms). 저장된 이유(reason)는 응답에 싣지 않는다
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaAlignmentGap {
    pub reference_start_ms: u32,
    pub reference_end_ms: u32,
}

/// 해시·공개 조건을 통과한 행. 악장 순서, 원본 id 순으로 온다. 작품 단위 지도 행은 `piece_part_id` 가 0 이다
#[derive(Debug, Clone, FromRow)]
pub(crate) struct MediaAlignmentRow {
    pub piece_part_id: u64,
    pub performance_source_id: u64,
    pub reference_source_id: u64,
    pub analyzer_version: String,
    pub step_ms: u16,
    pub reference_start_ms: u32,
    pub reference_end_ms: u32,
    pub runs: String,
    pub invalid: String,
    pub cost: f64,
    /// 이 원본의 이 악장(작품 단위면 WORK) 공개 구간
    pub segment_start_ms: u32,
    pub segment_end_ms: u32,
}

/// 행 하나를 응답 원본으로 바꾼다. JSON 이 깨졌거나 지도가 줄거나 이 원본의 공개 구간 밖을 가리키면 이유를 돌려준다
pub(crate) fn alignment_source(row: &MediaAlignmentRow) -> Result<MediaAlignmentSource, String> {
    let runs: Vec<MediaAlignmentRun> =
        serde_json::from_str(&row.runs).map_err(|error| format!("runs: {error}"))?;
    let invalid: Vec<MediaAlignmentGap> =
        serde_json::from_str(&row.invalid).map_err(|error| format!("invalid: {error}"))?;
    if runs.is_empty() || runs.iter().any(|run| run.positions_ms.is_empty()) {
        return Err("빈 조각".to_string());
    }
    if runs
        .iter()
        .any(|run| run.positions_ms.windows(2).any(|pair| pair[1] < pair[0]))
    {
        return Err("조각 안에서 지도가 줄어듦".to_string());
    }
    if runs
        .iter()
        .flat_map(|run| &run.positions_ms)
        .any(|position| *position < row.segment_start_ms || *position > row.segment_end_ms)
    {
        return Err("지도가 지금 원본 구간 밖을 가리킴".to_string());
    }
    Ok(MediaAlignmentSource {
        source_id: row.performance_source_id,
        cost: row.cost,
        runs,
        invalid,
    })
}

/// 행들을 악장별로 묶는다. 한 작품은 방식·간격이 하나여야 하므로 첫 악장과 다른 악장은 뺀다.
/// 기준 원본·범위가 섞인 악장은 통째로 뺀다(적재기가 막지만 손으로 고친 행을 막으려고).
/// 읽지 못한 행은 (악장, 원본, 이유)로 돌려준다
/// 작품 단위 지도 행(`work_rows`)은 악장 지도가 하나도 없을 때만 쓰고, 기준·방식이 섞이면 통째로 뺀다(악장 id 0 으로 알린다)
pub(crate) fn build_media_alignment_set(
    piece_id: i32,
    rows: &[MediaAlignmentRow],
    work_rows: &[MediaAlignmentRow],
) -> (MediaAlignmentSet, Vec<(u64, u64, String)>) {
    let mut parts: Vec<MediaAlignmentPart> = Vec::new();
    let mut method: Option<(String, u16)> = None;
    let mut dropped = Vec::new();
    let mut index = 0;
    while index < rows.len() {
        let part_id = rows[index].piece_part_id;
        let end = rows[index..]
            .iter()
            .position(|row| row.piece_part_id != part_id)
            .map_or(rows.len(), |offset| index + offset);
        let group = &rows[index..end];
        index = end;

        let first = &group[0];
        let mixed = group.iter().any(|row| {
            row.reference_source_id != first.reference_source_id
                || row.reference_start_ms != first.reference_start_ms
                || row.reference_end_ms != first.reference_end_ms
                || row.analyzer_version != first.analyzer_version
                || row.step_ms != first.step_ms
        });
        if mixed {
            dropped.push((part_id, 0, "악장 안에서 기준이 섞임".to_string()));
            continue;
        }
        let part_method = (first.analyzer_version.clone(), first.step_ms);
        match &method {
            Some(chosen) if *chosen != part_method => {
                dropped.push((part_id, 0, "작품 안에서 방식·간격이 다름".to_string()));
                continue;
            }
            Some(_) => {}
            None => method = Some(part_method),
        }
        let mut sources = Vec::new();
        for row in group {
            match alignment_source(row) {
                Ok(source) => sources.push(source),
                Err(reason) => dropped.push((part_id, row.performance_source_id, reason)),
            }
        }
        if sources.is_empty() {
            continue;
        }
        parts.push(MediaAlignmentPart {
            part_id,
            reference_source_id: first.reference_source_id,
            reference_start_ms: first.reference_start_ms,
            reference_end_ms: first.reference_end_ms,
            sources,
        });
    }
    let mut work = None;
    if parts.is_empty() {
        if let Some((found, work_method)) = build_work_alignment(work_rows, &mut dropped) {
            work = Some(found);
            method = Some(work_method);
        }
    } else if !work_rows.is_empty() {
        dropped.push((0, 0, "악장 지도가 있는 작품의 작품 단위 지도".to_string()));
    }
    let (method, step_ms) = match (parts.is_empty() && work.is_none(), method) {
        (false, Some((method, step_ms))) => (Some(method), Some(step_ms)),
        _ => (None, None),
    };
    (
        MediaAlignmentSet {
            piece_id,
            method,
            step_ms,
            parts,
            work,
        },
        dropped,
    )
}

/// 작품 단위 지도 행들을 하나로 묶는다. 기준·범위·방식이 섞였거나 읽을 원본이 없으면 None
fn build_work_alignment(
    rows: &[MediaAlignmentRow],
    dropped: &mut Vec<(u64, u64, String)>,
) -> Option<(MediaWorkAlignment, (String, u16))> {
    let first = rows.first()?;
    let mixed = rows.iter().any(|row| {
        row.reference_source_id != first.reference_source_id
            || row.reference_start_ms != first.reference_start_ms
            || row.reference_end_ms != first.reference_end_ms
            || row.analyzer_version != first.analyzer_version
            || row.step_ms != first.step_ms
    });
    if mixed {
        dropped.push((0, 0, "작품 단위 지도의 기준이 섞임".to_string()));
        return None;
    }
    let mut sources = Vec::new();
    for row in rows {
        match alignment_source(row) {
            Ok(source) => sources.push(source),
            Err(reason) => dropped.push((0, row.performance_source_id, reason)),
        }
    }
    if sources.is_empty() {
        return None;
    }
    Some((
        MediaWorkAlignment {
            reference_source_id: first.reference_source_id,
            reference_start_ms: first.reference_start_ms,
            reference_end_ms: first.reference_end_ms,
            sources,
        },
        (first.analyzer_version.clone(), first.step_ms),
    ))
}

#[cfg(test)]
mod tests {
    use super::{build_media_alignment_set, MediaAlignmentRow};
    use serde_json::json;

    fn row(part: u64, source: u64, reference: u64, runs: &str) -> MediaAlignmentRow {
        MediaAlignmentRow {
            piece_part_id: part,
            performance_source_id: source,
            reference_source_id: reference,
            analyzer_version: "chroma-dtw-chain-v1".to_string(),
            step_ms: 500,
            reference_start_ms: 10_000,
            reference_end_ms: 11_000,
            runs: runs.to_string(),
            invalid: r#"[{"referenceStartMs":10000,"referenceEndMs":10500,"reason":"landmark"}]"#
                .to_string(),
            cost: 0.035,
            segment_start_ms: 1_000,
            segment_end_ms: 3_000,
        }
    }

    const RUNS: &str = r#"[{"referenceStartMs":10000,"positionsMs":[1000,1400]},{"referenceStartMs":11000,"positionsMs":[1000]}]"#;

    #[test]
    fn parts_are_grouped_and_reason_is_not_served() {
        let rows = [
            row(40503, 57, 58, RUNS),
            row(40503, 62, 58, RUNS),
            row(40504, 57, 62, RUNS),
        ];
        let (set, dropped) = build_media_alignment_set(75, &rows, &[]);
        assert!(dropped.is_empty());
        let value = serde_json::to_value(&set).expect("직렬화");
        assert_eq!(value["method"], json!("chroma-dtw-chain-v1"));
        assert_eq!(value["stepMs"], json!(500));
        assert_eq!(value["parts"][0]["partId"], json!(40503));
        assert_eq!(value["parts"][0]["referenceSourceId"], json!(58));
        assert_eq!(
            value["parts"][0]["sources"].as_array().map(Vec::len),
            Some(2)
        );
        assert_eq!(
            value["parts"][1]["sources"][0]["runs"][1]["referenceStartMs"],
            json!(11000)
        );
        assert_eq!(
            value["parts"][0]["sources"][0]["invalid"][0],
            json!({"referenceStartMs": 10000, "referenceEndMs": 10500})
        );
    }

    #[test]
    fn mixed_reference_part_and_broken_rows_are_dropped() {
        let mut other_method = row(40504, 57, 62, RUNS);
        other_method.step_ms = 1_000;
        let rows = [
            row(40501, 57, 58, RUNS),
            row(40501, 62, 57, RUNS),
            row(
                40502,
                57,
                58,
                r#"[{"referenceStartMs":10000,"positionsMs":[1400,1000]}]"#,
            ),
            row(
                40502,
                62,
                58,
                r#"[{"referenceStartMs":10000,"positionsMs":[1000,9000]}]"#,
            ),
            row(40503, 57, 58, RUNS),
            other_method,
        ];
        let (set, dropped) = build_media_alignment_set(75, &rows, &[]);
        assert_eq!(
            set.parts
                .iter()
                .map(|part| part.part_id)
                .collect::<Vec<_>>(),
            vec![40503]
        );
        assert_eq!(dropped.len(), 4);
    }

    #[test]
    fn work_map_is_served_only_without_part_maps() {
        let work_rows = [row(0, 453, 456, RUNS), row(0, 455, 456, RUNS)];
        let (set, dropped) = build_media_alignment_set(103, &[], &work_rows);
        assert!(dropped.is_empty());
        let value = serde_json::to_value(&set).expect("직렬화");
        assert_eq!(value["method"], json!("chroma-dtw-chain-v1"));
        assert_eq!(value["stepMs"], json!(500));
        assert_eq!(value["parts"], json!([]));
        assert_eq!(value["work"]["referenceSourceId"], json!(456));
        assert!(value["work"].get("partId").is_none());
        assert_eq!(value["work"]["sources"].as_array().map(Vec::len), Some(2));

        // 악장 지도가 있으면 작품 단위 지도는 내보내지 않는다
        let (set, dropped) = build_media_alignment_set(75, &[row(40503, 57, 58, RUNS)], &work_rows);
        assert!(set.work.is_none());
        assert_eq!(dropped.len(), 1);

        // 기준이 섞이면 통째로 뺀다
        let mixed = [row(0, 453, 456, RUNS), row(0, 455, 453, RUNS)];
        let (set, _) = build_media_alignment_set(103, &[], &mixed);
        assert_eq!(
            serde_json::to_value(&set).expect("직렬화"),
            json!({"pieceId": 103, "method": null, "stepMs": null, "parts": []})
        );
    }

    #[test]
    fn empty_set_has_no_method() {
        let (set, _) = build_media_alignment_set(75, &[], &[]);
        let value = serde_json::to_value(&set).expect("직렬화");
        assert_eq!(
            value,
            json!({"pieceId": 75, "method": null, "stepMs": null, "parts": []})
        );
    }
}
