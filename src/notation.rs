//! 오선지 머리에 그리는 조성·박자. 비교 화면이 조표·박자표를 그리는 데 쓴다.
//!
//! 값은 출처가 있는 것만 넣는다(설계 B24: 제목 파싱·곡 상식으로 채우지 않음). 출처 URL 은
//! `piece_tonalities.source_url`, `piece_part_notations.*_source_url` 에 있고 API 로는 내보내지 않는다.
//! 으뜸음 철자는 프론트 `features/compare/lib/smufl.ts` 의 조표 표 키(`Bb`, `F#` …)와 같다.

use serde::{Deserialize, Serialize};

/// 으뜸음으로 받는 철자. 글자 하나에 `#` 이나 `b` 하나까지
pub const TONICS: [&str; 18] = [
    "C", "C#", "Db", "D", "D#", "Eb", "E", "F", "F#", "Gb", "G", "G#", "Ab", "A", "A#", "Bb", "B",
    "Cb",
];

/// 박자표 아래 숫자로 받는 값
pub const METER_UNITS: [u8; 6] = [1, 2, 4, 8, 16, 32];
/// 박자표 위 숫자 상한(골드베르크 변주곡 26번의 18/16 같은 값까지 받는다)
pub const MAX_METER_BEATS: u8 = 32;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum Mode {
    Major,
    Minor,
}

impl Mode {
    pub const fn as_str(self) -> &'static str {
        match self {
            Self::Major => "major",
            Self::Minor => "minor",
        }
    }

    pub fn parse(value: &str) -> Option<Self> {
        match value {
            "major" => Some(Self::Major),
            "minor" => Some(Self::Minor),
            _ => None,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Tonality {
    pub tonic: String,
    pub mode: Mode,
}

impl Tonality {
    pub fn validate(&self) -> Result<(), String> {
        if TONICS.contains(&self.tonic.as_str()) {
            Ok(())
        } else {
            Err(format!("tonic 철자가 표에 없음: {}", self.tonic))
        }
    }

    /// DB 두 칸(`tonic`, `key_mode`)에서 만든다. 하나라도 비었거나 모르는 값이면 없음으로 본다
    pub fn from_columns(tonic: Option<String>, mode: Option<String>) -> Option<Self> {
        let tonality = Self {
            tonic: tonic?,
            mode: Mode::parse(mode.as_deref()?)?,
        };
        tonality.validate().ok().map(|()| tonality)
    }
}

/// 박자표에 4/4 를 C, 2/2 를 ¢ 로 찍은 경우의 기호
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum MeterSymbol {
    Common,
    Cut,
}

impl MeterSymbol {
    pub const fn as_str(self) -> &'static str {
        match self {
            Self::Common => "common",
            Self::Cut => "cut",
        }
    }

    pub fn parse(value: &str) -> Option<Self> {
        match value {
            "common" => Some(Self::Common),
            "cut" => Some(Self::Cut),
            _ => None,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Meter {
    pub beats: u8,
    pub unit: u8,
    /// 악보가 숫자로 찍었거나 기호를 확인하지 못했으면 null
    pub symbol: Option<MeterSymbol>,
}

impl Meter {
    pub fn validate(&self) -> Result<(), String> {
        if self.beats == 0 || self.beats > MAX_METER_BEATS {
            return Err(format!(
                "beats 는 1~{MAX_METER_BEATS} 이어야 함: {}",
                self.beats
            ));
        }
        if !METER_UNITS.contains(&self.unit) {
            return Err(format!(
                "unit 은 1·2·4·8·16·32 중 하나여야 함: {}",
                self.unit
            ));
        }
        match self.symbol {
            Some(MeterSymbol::Common) if (self.beats, self.unit) != (4, 4) => {
                Err("symbol common 은 4/4 에만 씀".to_string())
            }
            Some(MeterSymbol::Cut) if (self.beats, self.unit) != (2, 2) => {
                Err("symbol cut 은 2/2 에만 씀".to_string())
            }
            _ => Ok(()),
        }
    }

    /// DB 세 칸에서 만든다. 박자 두 칸 중 하나라도 비었거나 규칙에 어긋나면 없음으로 본다
    pub fn from_columns(
        beats: Option<u8>,
        unit: Option<u8>,
        symbol: Option<String>,
    ) -> Option<Self> {
        let symbol = match symbol {
            Some(value) => Some(MeterSymbol::parse(&value)?),
            None => None,
        };
        let meter = Self {
            beats: beats?,
            unit: unit?,
            symbol,
        };
        meter.validate().ok().map(|()| meter)
    }
}

#[cfg(test)]
mod tests {
    use super::{Meter, MeterSymbol, Mode, Tonality};

    #[test]
    fn tonality_serializes_with_contract_spelling() {
        let tonality =
            Tonality::from_columns(Some("Bb".into()), Some("minor".into())).expect("조성");
        assert_eq!(
            serde_json::to_value(&tonality).expect("직렬화"),
            serde_json::json!({ "tonic": "Bb", "mode": "minor" })
        );
        assert_eq!(tonality.mode, Mode::Minor);
    }

    #[test]
    fn tonality_rejects_unknown_spelling_and_half_rows() {
        assert!(Tonality::from_columns(Some("B♭".into()), Some("major".into())).is_none());
        assert!(Tonality::from_columns(Some("bb".into()), Some("major".into())).is_none());
        assert!(Tonality::from_columns(Some("C".into()), Some("dorian".into())).is_none());
        assert!(Tonality::from_columns(Some("C".into()), None).is_none());
        assert!(Tonality::from_columns(None, Some("major".into())).is_none());
    }

    #[test]
    fn meter_serializes_symbol_or_null() {
        let common = Meter::from_columns(Some(4), Some(4), Some("common".into())).expect("박자");
        assert_eq!(
            serde_json::to_value(&common).expect("직렬화"),
            serde_json::json!({ "beats": 4, "unit": 4, "symbol": "common" })
        );
        let plain = Meter::from_columns(Some(3), Some(8), None).expect("박자");
        assert_eq!(
            serde_json::to_value(&plain).expect("직렬화"),
            serde_json::json!({ "beats": 3, "unit": 8, "symbol": null })
        );
        assert_eq!(
            Meter::from_columns(Some(2), Some(2), Some("cut".into()))
                .expect("박자")
                .symbol,
            Some(MeterSymbol::Cut)
        );
    }

    #[test]
    fn meter_rejects_symbol_on_wrong_fraction_and_bad_units() {
        assert!(Meter::from_columns(Some(2), Some(4), Some("common".into())).is_none());
        assert!(Meter::from_columns(Some(4), Some(4), Some("cut".into())).is_none());
        assert!(Meter::from_columns(Some(3), Some(5), None).is_none());
        assert!(Meter::from_columns(Some(0), Some(4), None).is_none());
        assert!(Meter::from_columns(Some(4), None, None).is_none());
        assert!(Meter::from_columns(Some(18), Some(16), None).is_some());
    }
}
