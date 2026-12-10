//! 작품 조성·악장 조성과 박자 적재기.
//!
//! `seed_pipeline/curation/piece-notation-*/notation.jsonl` 을 넣는다. 한 줄이 작품 하나(`kind: piece`)
//! 또는 악장 하나(`kind: part`)다. 값마다 출처 URL 과 출처 문구가 있어야 하고, 값이 없으면 까닭(`*NullReason`)을
//! 적는다. 값이 없는 줄은 DB 행을 지운다(출처 없는 값이 남지 않게).
//! 첫 SQL 전에 모든 줄을 검증하고 한 트랜잭션에서 넣는다. 같은 입력을 다시 넣으면 바뀌는 것이 없다.
//! 작품 제목·악장 영어 이름이 입력과 다르면 엉뚱한 행에 넣지 않도록 그 줄은 건너뛰고 보고서에 남긴다.

use serde::{Deserialize, Serialize};
use sqlx::{FromRow, MySql, Transaction};
use std::{collections::HashSet, fmt, fs, path::PathBuf};

use crate::db::DbPool;
use crate::notation::{Meter, Tonality};

const MAX_URL_LENGTH: usize = 500;
const METER_SOURCE_KINDS: [&str; 3] = ["score", "wikipedia-text", "wikipedia-incipit"];

#[derive(Debug, Clone)]
pub struct PieceNotationLoadOptions {
    pub input_path: PathBuf,
    pub dry_run: bool,
    pub run_id: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct PieceTonalityRecord {
    pub piece_id: i32,
    /// 넣을 행이 맞는지 보는 작품 제목(pieces.title)
    pub piece_title: String,
    pub tonality: Option<Tonality>,
    pub tonality_source: Option<String>,
    pub tonality_evidence: Option<String>,
    #[serde(default)]
    pub null_reason: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct PartNotationRecord {
    pub piece_id: i32,
    pub part_key: String,
    /// 넣을 행이 맞는지 보는 악장 영어 이름(piece_parts.name_en)
    pub part_name: String,
    pub tonality: Option<Tonality>,
    pub tonality_source: Option<String>,
    pub tonality_evidence: Option<String>,
    #[serde(default)]
    pub tonality_null_reason: Option<String>,
    pub meter: Option<Meter>,
    pub meter_source: Option<String>,
    /// score(악보 그림) | wikipedia-text | wikipedia-incipit
    pub meter_source_kind: Option<String>,
    pub meter_evidence: Option<String>,
    #[serde(default)]
    pub meter_null_reason: Option<String>,
    #[serde(default)]
    pub notes: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(tag = "kind", rename_all = "lowercase")]
pub enum NotationRecord {
    Piece(PieceTonalityRecord),
    Part(PartNotationRecord),
}

fn non_empty(value: &Option<String>) -> bool {
    value.as_deref().is_some_and(|text| !text.trim().is_empty())
}

fn validate_url(value: &Option<String>, field: &str) -> Result<(), String> {
    let url = value.as_deref().unwrap_or_default();
    if !url.starts_with("https://") || url.contains(char::is_whitespace) {
        return Err(format!("{field} 는 공백 없는 https URL 이어야 함"));
    }
    if url.len() > MAX_URL_LENGTH {
        return Err(format!("{field} 가 {MAX_URL_LENGTH}자를 넘음"));
    }
    Ok(())
}

/// 값이 있으면 출처 URL·문구가 있고 까닭이 없어야 하며, 값이 없으면 출처 없이 까닭만 있어야 한다
fn validate_sourced(
    has_value: bool,
    source: &Option<String>,
    evidence: &Option<String>,
    null_reason: &Option<String>,
    field: &str,
) -> Result<(), String> {
    if has_value {
        validate_url(source, &format!("{field}Source"))?;
        if !non_empty(evidence) {
            return Err(format!("{field}Evidence 가 비었음"));
        }
        if null_reason.is_some() {
            return Err(format!("{field} 값이 있는데 까닭도 있음"));
        }
    } else {
        if source.is_some() || evidence.is_some() {
            return Err(format!("{field} 값이 없는데 출처가 있음"));
        }
        if !non_empty(null_reason) {
            return Err(format!("{field} 값이 없으면 까닭이 있어야 함"));
        }
    }
    Ok(())
}

impl PieceTonalityRecord {
    pub fn validate(&self) -> Result<(), String> {
        if self.piece_id <= 0 {
            return Err("pieceId 는 양수여야 함".to_string());
        }
        if self.piece_title.trim().is_empty() {
            return Err("pieceTitle 이 비었음".to_string());
        }
        if let Some(tonality) = &self.tonality {
            tonality.validate()?;
        }
        validate_sourced(
            self.tonality.is_some(),
            &self.tonality_source,
            &self.tonality_evidence,
            &self.null_reason,
            "tonality",
        )
    }
}

impl PartNotationRecord {
    pub fn validate(&self) -> Result<(), String> {
        if self.piece_id <= 0 {
            return Err("pieceId 는 양수여야 함".to_string());
        }
        if self.part_key.trim().is_empty() || self.part_key.len() > 150 {
            return Err("partKey 는 1~150자여야 함".to_string());
        }
        if self.part_name.trim().is_empty() {
            return Err("partName 이 비었음".to_string());
        }
        if let Some(tonality) = &self.tonality {
            tonality.validate()?;
        }
        validate_sourced(
            self.tonality.is_some(),
            &self.tonality_source,
            &self.tonality_evidence,
            &self.tonality_null_reason,
            "tonality",
        )?;
        if let Some(meter) = &self.meter {
            meter.validate()?;
            let kind = self.meter_source_kind.as_deref().unwrap_or_default();
            if !METER_SOURCE_KINDS.contains(&kind) {
                return Err(format!(
                    "meterSourceKind 는 {METER_SOURCE_KINDS:?} 중 하나여야 함"
                ));
            }
            // LilyPond 악보 예시는 4/4 를 기본으로 C 로 찍어서 판본의 기호를 알려 주지 않는다
            if meter.symbol.is_some() && kind == "wikipedia-incipit" {
                return Err("wikipedia-incipit 출처로는 symbol 을 정하지 않음".to_string());
            }
        } else if self.meter_source_kind.is_some() {
            return Err("meter 값이 없는데 meterSourceKind 가 있음".to_string());
        }
        validate_sourced(
            self.meter.is_some(),
            &self.meter_source,
            &self.meter_evidence,
            &self.meter_null_reason,
            "meter",
        )
    }
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct NotationMutationCounts {
    pub inserted: u64,
    pub updated: u64,
    pub deleted: u64,
    pub unchanged: u64,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SkippedNotation {
    pub piece_id: i32,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub part_key: Option<String>,
    pub reason: &'static str,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct PieceNotationLoadReport {
    pub status: &'static str,
    pub input_path: String,
    pub piece_rows: usize,
    pub part_rows: usize,
    pub dry_run: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    /// 실제로 바꾼 수. dry-run 이면 0 이다
    pub piece_tonalities: NotationMutationCounts,
    pub part_notations: NotationMutationCounts,
    /// 바꿀 계획. dry-run 이어도 센다
    pub planned_piece_tonalities: NotationMutationCounts,
    pub planned_part_notations: NotationMutationCounts,
    pub skipped: Vec<SkippedNotation>,
}

#[derive(Debug)]
pub enum PieceNotationLoadError {
    Input {
        code: &'static str,
        message: String,
        line: Option<usize>,
    },
    Database(sqlx::Error),
}

impl PieceNotationLoadError {
    pub const fn code(&self) -> &'static str {
        match self {
            Self::Input { code, .. } => code,
            Self::Database(_) => "DATABASE_ERROR",
        }
    }

    pub const fn line(&self) -> Option<usize> {
        match self {
            Self::Input { line, .. } => *line,
            Self::Database(_) => None,
        }
    }

    pub const fn exit_code(&self) -> i32 {
        match self {
            Self::Input { .. } => 2,
            Self::Database(_) => 3,
        }
    }

    fn input(code: &'static str, message: impl Into<String>, line: Option<usize>) -> Self {
        Self::Input {
            code,
            message: message.into(),
            line,
        }
    }
}

impl fmt::Display for PieceNotationLoadError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Input { message, .. } => formatter.write_str(message),
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
        }
    }
}

impl std::error::Error for PieceNotationLoadError {}

impl From<sqlx::Error> for PieceNotationLoadError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

/// JSONL 을 읽어 검증한다. 빈 줄은 건너뛴다. 같은 작품·악장이 두 번 나오면 거부한다
pub fn parse_records(text: &str) -> Result<Vec<NotationRecord>, PieceNotationLoadError> {
    let mut records = Vec::new();
    let mut seen_pieces = HashSet::new();
    let mut seen_parts = HashSet::new();
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let record: NotationRecord = serde_json::from_str(line).map_err(|error| {
            PieceNotationLoadError::input("INVALID_JSON", error.to_string(), Some(line_number))
        })?;
        let invalid = |message: String| {
            PieceNotationLoadError::input("INVALID_RECORD", message, Some(line_number))
        };
        match &record {
            NotationRecord::Piece(piece) => {
                piece.validate().map_err(invalid)?;
                if !seen_pieces.insert(piece.piece_id) {
                    return Err(PieceNotationLoadError::input(
                        "DUPLICATE_PIECE",
                        format!("pieceId {} 가 두 번 나옴", piece.piece_id),
                        Some(line_number),
                    ));
                }
            }
            NotationRecord::Part(part) => {
                part.validate().map_err(invalid)?;
                if !seen_parts.insert((part.piece_id, part.part_key.clone())) {
                    return Err(PieceNotationLoadError::input(
                        "DUPLICATE_PART",
                        format!(
                            "pieceId {} partKey {} 가 두 번 나옴",
                            part.piece_id, part.part_key
                        ),
                        Some(line_number),
                    ));
                }
            }
        }
        records.push(record);
    }
    Ok(records)
}

#[derive(Debug, FromRow, PartialEq, Eq)]
struct StoredPieceTonality {
    tonic: String,
    key_mode: String,
    source_url: String,
}

#[derive(Debug, FromRow, PartialEq, Eq)]
struct StoredPartNotation {
    tonic: Option<String>,
    key_mode: Option<String>,
    tonality_source_url: Option<String>,
    meter_beats: Option<u8>,
    meter_unit: Option<u8>,
    meter_symbol: Option<String>,
    meter_source_url: Option<String>,
}

impl StoredPartNotation {
    fn from_record(record: &PartNotationRecord) -> Self {
        let tonality = record.tonality.as_ref();
        let meter = record.meter.as_ref();
        Self {
            tonic: tonality.map(|value| value.tonic.clone()),
            key_mode: tonality.map(|value| value.mode.as_str().to_string()),
            tonality_source_url: tonality.and(record.tonality_source.clone()),
            meter_beats: meter.map(|value| value.beats),
            meter_unit: meter.map(|value| value.unit),
            meter_symbol: meter
                .and_then(|value| value.symbol)
                .map(|symbol| symbol.as_str().to_string()),
            meter_source_url: meter.and(record.meter_source.clone()),
        }
    }

    fn is_empty(&self) -> bool {
        self.tonic.is_none() && self.meter_beats.is_none()
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Plan {
    Insert,
    Update,
    Delete,
    Unchanged,
}

fn plan_for<T: PartialEq>(stored: Option<&T>, desired: Option<&T>) -> Plan {
    match (stored, desired) {
        (None, None) => Plan::Unchanged,
        (None, Some(_)) => Plan::Insert,
        (Some(_), None) => Plan::Delete,
        (Some(stored), Some(desired)) if stored == desired => Plan::Unchanged,
        (Some(_), Some(_)) => Plan::Update,
    }
}

fn count(counts: &mut NotationMutationCounts, plan: Plan) {
    match plan {
        Plan::Insert => counts.inserted += 1,
        Plan::Update => counts.updated += 1,
        Plan::Delete => counts.deleted += 1,
        Plan::Unchanged => counts.unchanged += 1,
    }
}

pub struct PieceNotationLoader;

impl PieceNotationLoader {
    pub async fn load(
        pool: &DbPool,
        options: &PieceNotationLoadOptions,
    ) -> Result<PieceNotationLoadReport, PieceNotationLoadError> {
        let text = fs::read_to_string(&options.input_path).map_err(|error| {
            PieceNotationLoadError::input(
                "INPUT_READ_ERROR",
                format!("입력을 읽을 수 없음: {error}"),
                None,
            )
        })?;
        let records = parse_records(&text)?;

        let mut transaction = pool.begin().await?;
        let mut pieces = NotationMutationCounts::default();
        let mut parts = NotationMutationCounts::default();
        let mut skipped = Vec::new();

        for record in &records {
            match record {
                NotationRecord::Piece(record) => {
                    match Self::load_piece(&mut transaction, record).await? {
                        Ok(plan) => count(&mut pieces, plan),
                        Err(reason) => skipped.push(SkippedNotation {
                            piece_id: record.piece_id,
                            part_key: None,
                            reason,
                        }),
                    }
                }
                NotationRecord::Part(record) => {
                    match Self::load_part(&mut transaction, record).await? {
                        Ok(plan) => count(&mut parts, plan),
                        Err(reason) => skipped.push(SkippedNotation {
                            piece_id: record.piece_id,
                            part_key: Some(record.part_key.clone()),
                            reason,
                        }),
                    }
                }
            }
        }

        let (applied_pieces, applied_parts) = if options.dry_run {
            transaction.rollback().await?;
            (
                NotationMutationCounts::default(),
                NotationMutationCounts::default(),
            )
        } else {
            transaction.commit().await?;
            (pieces.clone(), parts.clone())
        };

        Ok(PieceNotationLoadReport {
            status: "succeeded",
            input_path: options.input_path.to_string_lossy().into_owned(),
            piece_rows: records
                .iter()
                .filter(|record| matches!(record, NotationRecord::Piece(_)))
                .count(),
            part_rows: records
                .iter()
                .filter(|record| matches!(record, NotationRecord::Part(_)))
                .count(),
            dry_run: options.dry_run,
            run_id: options.run_id.clone(),
            piece_tonalities: applied_pieces,
            part_notations: applied_parts,
            planned_piece_tonalities: pieces,
            planned_part_notations: parts,
            skipped,
        })
    }

    async fn load_piece(
        transaction: &mut Transaction<'_, MySql>,
        record: &PieceTonalityRecord,
    ) -> Result<Result<Plan, &'static str>, sqlx::Error> {
        let title =
            sqlx::query_scalar::<_, String>("SELECT title FROM pieces WHERE id = ? FOR UPDATE")
                .bind(record.piece_id)
                .fetch_optional(&mut **transaction)
                .await?;
        match title {
            None => return Ok(Err("PIECE_NOT_FOUND")),
            Some(title) if title != record.piece_title => return Ok(Err("PIECE_TITLE_CHANGED")),
            Some(_) => {}
        }

        let stored = sqlx::query_as::<_, StoredPieceTonality>(
            "SELECT CAST(tonic AS CHAR CHARACTER SET utf8mb4) AS tonic,
                    CAST(key_mode AS CHAR CHARACTER SET utf8mb4) AS key_mode,
                    source_url
             FROM piece_tonalities WHERE piece_id = ? FOR UPDATE",
        )
        .bind(record.piece_id)
        .fetch_optional(&mut **transaction)
        .await?;
        let desired = record
            .tonality
            .as_ref()
            .map(|tonality| StoredPieceTonality {
                tonic: tonality.tonic.clone(),
                key_mode: tonality.mode.as_str().to_string(),
                source_url: record.tonality_source.clone().unwrap_or_default(),
            });

        let plan = plan_for(stored.as_ref(), desired.as_ref());
        match (plan, desired) {
            (Plan::Insert | Plan::Update, Some(desired)) => {
                sqlx::query(
                    "INSERT INTO piece_tonalities (piece_id, tonic, key_mode, source_url)
                     VALUES (?, ?, ?, ?)
                     ON DUPLICATE KEY UPDATE
                         tonic = VALUES(tonic),
                         key_mode = VALUES(key_mode),
                         source_url = VALUES(source_url)",
                )
                .bind(record.piece_id)
                .bind(&desired.tonic)
                .bind(&desired.key_mode)
                .bind(&desired.source_url)
                .execute(&mut **transaction)
                .await?;
            }
            (Plan::Delete, _) => {
                sqlx::query("DELETE FROM piece_tonalities WHERE piece_id = ?")
                    .bind(record.piece_id)
                    .execute(&mut **transaction)
                    .await?;
            }
            _ => {}
        }
        Ok(Ok(plan))
    }

    async fn load_part(
        transaction: &mut Transaction<'_, MySql>,
        record: &PartNotationRecord,
    ) -> Result<Result<Plan, &'static str>, sqlx::Error> {
        let part = sqlx::query_as::<_, (u64, Option<String>)>(
            "SELECT id, name_en FROM piece_parts WHERE piece_id = ? AND part_key = ? FOR UPDATE",
        )
        .bind(record.piece_id)
        .bind(&record.part_key)
        .fetch_optional(&mut **transaction)
        .await?;
        let part_id = match part {
            None => return Ok(Err("PART_NOT_FOUND")),
            Some((_, name)) if name.as_deref() != Some(record.part_name.as_str()) => {
                return Ok(Err("PART_NAME_CHANGED"));
            }
            Some((id, _)) => id,
        };

        let stored = sqlx::query_as::<_, StoredPartNotation>(
            "SELECT CAST(tonic AS CHAR CHARACTER SET utf8mb4) AS tonic,
                    CAST(key_mode AS CHAR CHARACTER SET utf8mb4) AS key_mode,
                    tonality_source_url,
                    meter_beats,
                    meter_unit,
                    CAST(meter_symbol AS CHAR CHARACTER SET utf8mb4) AS meter_symbol,
                    meter_source_url
             FROM piece_part_notations WHERE piece_part_id = ? FOR UPDATE",
        )
        .bind(part_id)
        .fetch_optional(&mut **transaction)
        .await?;
        let desired = Some(StoredPartNotation::from_record(record)).filter(|row| !row.is_empty());

        let plan = plan_for(stored.as_ref(), desired.as_ref());
        match (plan, desired) {
            (Plan::Insert | Plan::Update, Some(desired)) => {
                sqlx::query(
                    "INSERT INTO piece_part_notations
                         (piece_part_id, tonic, key_mode, tonality_source_url,
                          meter_beats, meter_unit, meter_symbol, meter_source_url)
                     VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                     ON DUPLICATE KEY UPDATE
                         tonic = VALUES(tonic),
                         key_mode = VALUES(key_mode),
                         tonality_source_url = VALUES(tonality_source_url),
                         meter_beats = VALUES(meter_beats),
                         meter_unit = VALUES(meter_unit),
                         meter_symbol = VALUES(meter_symbol),
                         meter_source_url = VALUES(meter_source_url)",
                )
                .bind(part_id)
                .bind(&desired.tonic)
                .bind(&desired.key_mode)
                .bind(&desired.tonality_source_url)
                .bind(desired.meter_beats)
                .bind(desired.meter_unit)
                .bind(&desired.meter_symbol)
                .bind(&desired.meter_source_url)
                .execute(&mut **transaction)
                .await?;
            }
            (Plan::Delete, _) => {
                sqlx::query("DELETE FROM piece_part_notations WHERE piece_part_id = ?")
                    .bind(part_id)
                    .execute(&mut **transaction)
                    .await?;
            }
            _ => {}
        }
        Ok(Ok(plan))
    }
}

#[cfg(test)]
mod tests {
    use super::{parse_records, NotationRecord};

    const PIECE: &str = r#"{"kind":"piece","pieceId":75,"pieceTitle":"교향곡 5번","tonality":{"tonic":"C","mode":"minor"},"tonalitySource":"https://www.wikidata.org/wiki/Q188709","tonalityEvidence":"P826 = C minor"}"#;
    const PART: &str = r#"{"kind":"part","pieceId":75,"partKey":"mb:iv","partName":"IV. Allegro","tonality":{"tonic":"C","mode":"major"},"tonalitySource":"https://imslp.org/wiki/x","tonalityEvidence":"Allegro ({{K|C}})","meter":{"beats":4,"unit":4,"symbol":"common"},"meterSource":"https://archive.org/download/x/x.pdf","meterSourceKind":"score","meterEvidence":"p.71: C"}"#;

    #[test]
    fn piece_and_part_lines_are_parsed() {
        let records = parse_records(&format!("{PIECE}\n\n{PART}\n")).expect("입력");
        assert_eq!(records.len(), 2);
        assert!(matches!(&records[0], NotationRecord::Piece(piece) if piece.piece_id == 75));
        let NotationRecord::Part(part) = &records[1] else {
            panic!("악장 줄");
        };
        assert_eq!(part.meter.as_ref().map(|meter| meter.beats), Some(4));
    }

    #[test]
    fn null_values_need_a_reason_and_no_source() {
        let null_piece = r#"{"kind":"piece","pieceId":148,"pieceTitle":"오페라","tonality":null,"tonalitySource":null,"tonalityEvidence":null,"nullReason":"오페라"}"#;
        assert!(parse_records(null_piece).is_ok());
        let no_reason = null_piece.replace(r#","nullReason":"오페라""#, "");
        assert!(parse_records(&no_reason).is_err());
        let source_without_value = null_piece.replace(
            r#""tonalitySource":null"#,
            r#""tonalitySource":"https://x""#,
        );
        assert!(parse_records(&source_without_value).is_err());
        let reason_with_value = format!(r#"{},"nullReason":"x"}}"#, &PIECE[..PIECE.len() - 1]);
        assert!(parse_records(&reason_with_value).is_err());
    }

    #[test]
    fn values_need_https_source_and_evidence() {
        assert!(parse_records(&PIECE.replace("https://www", "http://www")).is_err());
        assert!(parse_records(&PIECE.replace("P826 = C minor", " ")).is_err());
        assert!(parse_records(
            &PART.replace(r#""meterEvidence":"p.71: C""#, r#""meterEvidence":null"#)
        )
        .is_err());
    }

    #[test]
    fn bad_spelling_symbol_and_kind_are_rejected() {
        assert!(parse_records(&PIECE.replace(r#""tonic":"C""#, r#""tonic":"c""#)).is_err());
        assert!(parse_records(&PART.replace(r#""beats":4"#, r#""beats":2"#)).is_err());
        assert!(parse_records(&PART.replace(r#""score""#, r#""memory""#)).is_err());
        // 악보 예시(LilyPond)로는 C·¢ 기호를 정하지 않는다
        assert!(parse_records(&PART.replace(r#""score""#, r#""wikipedia-incipit""#)).is_err());
        let incipit_numeric = PART
            .replace(r#""score""#, r#""wikipedia-incipit""#)
            .replace(r#""symbol":"common""#, r#""symbol":null"#);
        assert!(parse_records(&incipit_numeric).is_ok());
    }

    #[test]
    fn duplicates_and_unknown_fields_are_rejected() {
        assert!(parse_records(&format!("{PIECE}\n{PIECE}")).is_err());
        assert!(parse_records(&format!("{PART}\n{PART}")).is_err());
        assert!(parse_records(&PIECE.replacen('{', r#"{"extra":1,"#, 1)).is_err());
        assert!(parse_records(&PIECE.replace(r#""kind":"piece""#, r#""kind":"opera""#)).is_err());
    }
}
