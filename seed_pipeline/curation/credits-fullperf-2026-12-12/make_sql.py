"""전곡 시범 묶음에서 빠진 지휘자·악단과 그 크레딧 SQL 을 만든다.

사용: python3 make_sql.py <출력 폴더>
출력 폴더에 migrations/ 로 갈 파일과 pending/ 폴더(아직 운영에 없는 묶음)를 쓴다.
artist-faces.jsonl 이 있으면 새 인물·악단의 얼굴 그림 SQL 도 쓴다.
"""

import json
import sys
from pathlib import Path
from typing import NamedTuple
from uuid import NAMESPACE_URL, uuid5

HERE = Path(__file__).parent
WD: dict[str, dict[str, object]] = json.loads(
    (HERE / "wikidata-snapshot.json").read_text(encoding="utf-8")
)
# MusicBrainz 에서 다른 MBID 로 리다이렉트되는 값은 뺀다.
DROP = {("Q502664", "musicbrainz_artist", "3dd06aa7-e1fe-44c5-bd98-2fdd6db9d675")}

Identifier = tuple[str, str]


class Entity(NamedTuple):
    key: str
    kind: str
    ko: str
    en: str
    category: str
    tier: str
    birth: str | None
    nationality: str


class Credit(NamedTuple):
    video: str
    namespace: str
    external_id: str
    role: str
    order: int


class Bundle(NamedTuple):
    filename: str
    piece: int
    header: list[str]
    credits: list[Credit]
    # (영상, 1에서 2로 미룰 악단의 wikidata)
    bumps: list[tuple[str, str]]


P = "person"
E = "ensemble"
ENTITIES = [
    Entity("Q323075", P, "장한나", "Han-Na Chang", "conductor", "B", "1982", "South Korea"),
    Entity("Q139009246", P, "루네 베르그만", "Rune Bergmann", "conductor", "B", "1976", "Norway"),
    Entity("Q2060404", P, "바실리 페트렌코", "Vasily Petrenko", "conductor", "B", "1976", "Russia"),
    Entity(
        "Q3508805", P, "야쿠프 흐루샤", "Jakub Hrůša", "conductor", "B", "1981", "Czech Republic"
    ),
    Entity(
        "Q11345058", P, "야체크 카스프시크", "Jacek Kaspszyk", "conductor", "B", "1952", "Poland"
    ),
    Entity("Q502664", P, "안드레이 보레이코", "Andrey Boreyko", "conductor", "B", "1957", "Russia"),
    Entity("Q2829513", P, "알랭 알티노글루", "Alain Altinoglu", "conductor", "B", "1975", "France"),
    Entity("Q56192469", P, "다니엘레 폴리니", "Daniele Pollini", "pianist", "B", "1978", "Italy"),
    Entity("Q1489190", P, "가브리엘 펠츠", "Gabriel Feltz", "conductor", "B", "1971", "Germany"),
    Entity(
        "Q1981398", E, "캘거리 필하모닉 오케스트라", "Calgary Philharmonic Orchestra",
        "orchestra", "B", "1955", "Canada",
    ),
    Entity(
        "Q1042152", E, "프라하 필하모니아", "Prague Philharmonia",
        "orchestra", "B", "1994", "Czech Republic",
    ),
    Entity(
        "Q1154089", E, "바르샤바 국립 필하모닉 오케스트라", "Warsaw Philharmonic Orchestra",
        "orchestra", "B", "1901", "Poland",
    ),
    Entity(
        "Q265481", E, "프랑크푸르트 방송 교향악단", "Frankfurt Radio Symphony",
        "orchestra", "B", "1929", "Germany",
    ),
    Entity(
        "Q673575", E, "톤할레 오케스트라 취리히", "Tonhalle-Orchester Zürich",
        "orchestra", "B", "1868", "Switzerland",
    ),
    Entity(
        "Q3175958", E, "갈리시아 교향악단", "Orquesta Sinfónica de Galicia",
        "orchestra", "B", "1992", "Spain",
    ),
    Entity(
        "Q2369632", E, "네덜란드 방송 체임버 필하모닉", "Netherlands Radio Chamber Philharmonic",
        "orchestra", "B", "2005", "Netherlands",
    ),
]
HKARTE_MBID = "d80af41d-a16e-4b32-9331-f71845f94a9f"
HKARTE = Entity(
    "mb", E, "한경arte필하모닉", "Hankyung arte Philharmonic",
    "orchestra", "B", "2015", "South Korea",
)
VARSOVIA_ENTITY = "9dde88a3-a8ce-5771-a290-9fc44d984222"

ARTIST_HEADER = [
    "오늘 전곡 시범 묶음에서 「DB 에 없어 크레딧에 안 넣음」으로 남은 지휘자·악단을 추가한다.",
    "",
    "202608050059 와 같은 방식이다. authority_entities.id 는 강한 식별자를 정렬해 이은",
    "문자열의 uuid5 다. 식별자는 각 Wikidata 항목에 실린 값만 쓴다. 이름만으로",
    "MusicBrainz 등을 이어 붙이지 않았다.",
    "  보레이코의 MBID 3dd06aa7… 은 ee363c51… 로 리다이렉트돼 뺐다.",
    "  베르그만(Q139009246)은 Wikidata 에 MBID 가 없어 wikidata·gnd·viaf 만 둔다.",
    "  한경arte필하모닉은 Wikidata 항목이 없어 MusicBrainz 아티스트(d80af41d…, 2015 창단,",
    "  한국, 공식 사이트 hkphil.com 링크)만으로 만든다.",
    "신포니아 바르소비아는 엔티티 9dde88a3…(seed, 식별자·영어 이름)가 이미 있어 artists 행과",
    "한국어 이름만 붙인다. 엔티티와 식별자는 건드리지 않는다.",
    "",
    "한국어 이름: 장한나·카스프시크·프랑크푸르트 방송 교향악단은 Wikidata 한국어 라벨을",
    "따랐다. 바르샤바 필은 라벨(「바르샤바 국립 필하모니 관현악단」) 대신 DB 의 다른 악단과",
    "같은 꼴로 적었고, 영어 이름도 영상 설명의 표기(Warsaw Philharmonic Orchestra)를 따랐다.",
    "프라하 필하모니아는 라벨이 「프라하 필하모닉」이라 체코 필과 헷갈려 원어대로 음역했다.",
    "나머지는 음역했다. 악단의 birth_year 는 창단 연도(Wikidata P571)다.",
    "장한나는 지휘 크레딧으로 쓰여 category 를 conductor 로, 다니엘레 폴리니는 Wikidata",
    "직업대로 pianist 로 둔다(크레딧 역할은 따로 conductor).",
]

W = "wikidata"
WARSAW = "Q1154089"
FRANKFURT = "Q265481"
LOADED_HEADER = [
    "운영에 이미 올라간 전곡 시범 세 묶음(쇼팽 피아노 협주곡 1번 132, 드보르자크 교향곡 9번 197,",
    "드보르자크 첼로 협주곡 198)에 빠졌던 지휘자·악단 크레딧을 채운다.",
    "202612139801 이 먼저다.",
    "",
    "순서는 협주곡이 독주자(0, primary) → 지휘자(1) → 악단(2), 교향곡이 지휘자(0, primary) →",
    "악단(1)이다. 지휘자가 없는 협주곡의 악단은 기존 꼴대로 1에 둔다.",
    "",
    "근거는 영상 설명(설명이 비면 공식 채널의 영상 제목) 원문이다. 곡 상식이나 기억으로",
    "채우지 않았다.",
    "  614oSsDS734 조성진 (Chopin Institute) \"Jacek Kaspszyk – dyrygent / conductor",  # noqa: RUF001
    "    Orkiestra Filharmonii Narodowej / Warsaw Philharmonic Orchestra\"",
    "  GI4kddnwrSY 에릭 루 (Chopin Institute) \"Jacek Kaspszyk – conductor /",  # noqa: RUF001
    "    Warsaw Philharmonic Orchestra\"",
    "  UcOjKXIR8Iw 브루스 리우 (Chopin Institute) \"THE WARSAW PHILHARMONIC SYMPHONY ORCHESTRA",
    "    … ANDRZEJ BOREYKO dyrygent / conductor\"",
    "  qmhg5v9nk-k 아르헤리치 (Martha Argerich Archive, 팬 채널) \"Conductor Jacek Kaspsyk",
    "    Sunfonia Varsovia Orchestra\". 오타가 있어 쇼팽 연구소 음반 NIFCCD 038",
    "    (2010-08-27 실황, Sinfonia Varsovia · Jacek Kaspszyk)과 대조했다.",
    "  jOofzffyDSA 오로스코에스트라다 (hr-Sinfonieorchester 공식)",
    "    \"hr-Sinfonieorchester – Frankfurt Radio Symphony\"",  # noqa: RUF001
    "  uOmaQSqnPfw 예르비 (DW Classical Music 공식)",
    "    \"Paavo Järvi and the Tonhalle-Orchester Zürich\"",
    "  RPYCKewOv_s 문태국 (GS칼텍스 예울마루 공식, 설명 없음) 제목",
    "    \"첼리스트 문태국, 지휘 최수열, 한경arte필하모닉\". 최수열은 Wikidata·MusicBrainz",
    "    항목이 없어 넣지 않는다. 악단만 넣는다.",
    "  m1Ry8orGX78 마이스키 (crediatv 공식)",
    "    \"장한나(지휘), 미샤 마이스키(첼로), 디토 오케스트라\".",
    "    디토 오케스트라는 식별자가 없어 넣지 않는다. 지휘자만 넣는다.",
    "  190faUQ7xJg 요요 마 (Calgary Philharmonic Orchestra 공식) \"Conducted by Rune Bergmann",
    "    … Calgary Philharmonic Orchestra\"",
    "  1-YiERbdGsQ 페란데스 (본인 공식 채널) \"with Vasily Petrenko and Israel Philharmonic\".",
    "    이스라엘 필이 지휘자 없이 1에 있어 2로 미루고 페트렌코를 1에 넣는다.",
    "  -cZhbxnkxaU 모저 (본인 공식 채널) \"Jakub Hrůša, Concductor / Prague Philharmonia\"",
]
LOADED: list[tuple[int, list[Credit]]] = [
    (132, [
        Credit("614oSsDS734", W, "Q11345058", "conductor", 1),
        Credit("614oSsDS734", W, WARSAW, "orchestra", 2),
        Credit("GI4kddnwrSY", W, "Q11345058", "conductor", 1),
        Credit("GI4kddnwrSY", W, WARSAW, "orchestra", 2),
        Credit("UcOjKXIR8Iw", W, "Q502664", "conductor", 1),
        Credit("UcOjKXIR8Iw", W, WARSAW, "orchestra", 2),
        Credit("qmhg5v9nk-k", W, "Q11345058", "conductor", 1),
        Credit("qmhg5v9nk-k", W, "Q598715", "orchestra", 2),
    ]),
    (197, [
        Credit("jOofzffyDSA", W, FRANKFURT, "orchestra", 1),
        Credit("uOmaQSqnPfw", W, "Q673575", "orchestra", 1),
    ]),
    (198, [
        Credit("RPYCKewOv_s", "musicbrainz_artist", HKARTE_MBID, "orchestra", 1),
        Credit("m1Ry8orGX78", W, "Q323075", "conductor", 1),
        Credit("190faUQ7xJg", W, "Q139009246", "conductor", 1),
        Credit("190faUQ7xJg", W, "Q1981398", "orchestra", 2),
        Credit("1-YiERbdGsQ", W, "Q2060404", "conductor", 1),
        Credit("-cZhbxnkxaU", W, "Q3508805", "conductor", 1),
        Credit("-cZhbxnkxaU", W, "Q1042152", "orchestra", 2),
    ]),
]

LOADED_NOTE = "원본이 있어야 줄이 들어간다. 202612139801 이 먼저다."
BUNDLES = [
    Bundle(
        "202612139803_fill_emperor_fullperf_credits.sql",
        80,
        [
            "베토벤 피아노 협주곡 5번 「황제」(80) 전곡 시범 묶음의 빠진 지휘자·악단 크레딧.",
            "묶음(PR #185)은 운영에 적재됐다. " + LOADED_NOTE,
            "",
            "근거(영상 설명 원문):",
            "  yTLOQGF-c1E 마우리치오 폴리니 (SinfonicadeGalicia 공식)",
            "    \"Orquesta Sinfónica de Galicia / Daniele Pollini, director /",
            "    Maurizio Pollini, piano\"",
            "  Uo3DDA6k_X0 김선욱 (KBS클래식 공식)",
            "    \"#지휘(Conductor) : 가브리엘 펠츠(Gabriel Feltz)\".",
            "    KBS교향악단이 지휘자 없이 1에 있어 2로 미루고 펠츠를 1에 넣는다.",
            "  oYLyfaRxh9o 피에몬테시 (hr-Sinfonieorchester 공식)",
            "    \"hr-Sinfonieorchester – Frankfurt Radio Symphony … Alain Altinoglu, Dirigent\"",  # noqa: RUF001
            "  qP9gE8Enxfo 조성진의 원코리아오케스트라는 식별자가 없어 넣지 않는다.",
        ],
        [
            Credit("yTLOQGF-c1E", W, "Q56192469", "conductor", 1),
            Credit("yTLOQGF-c1E", W, "Q3175958", "orchestra", 2),
            Credit("Uo3DDA6k_X0", W, "Q1489190", "conductor", 1),
            Credit("oYLyfaRxh9o", W, "Q2829513", "conductor", 1),
            Credit("oYLyfaRxh9o", W, FRANKFURT, "orchestra", 2),
        ],
        [("Uo3DDA6k_X0", "Q489429")],
    ),
    Bundle(
        "202612139804_fill_beethoven_violin_concerto_fullperf_credits.sql",
        81,
        [
            "베토벤 바이올린 협주곡(81) 전곡 시범 묶음의 빠진 지휘자·악단 크레딧.",
            "묶음(PR #187)은 운영에 적재됐다. " + LOADED_NOTE,
            "",
            "근거(영상 설명 원문):",
            "  hb0BaqptoLo 힐러리 한 (hr-Sinfonieorchester 공식)",
            "    \"hr-Sinfonieorchester – Frankfurt Radio Symphony ∙ Hilary Hahn, Violine ∙",  # noqa: RUF001
            "    Alain Altinoglu, Dirigent\"",
            "  opQYmwJu6rw 정경화의 악단은 넣지 않는다. KBS교향악단 공식 채널이지만 설명에",
            "    악단 이름이 없다(출연: 정명훈(지휘), 정경화(바이올린)). 채널 이름은 악단",
            "    근거로 치지 않는다.",
        ],
        [
            Credit("hb0BaqptoLo", W, "Q2829513", "conductor", 1),
            Credit("hb0BaqptoLo", W, FRANKFURT, "orchestra", 2),
        ],
        [],
    ),
    Bundle(
        "202612139805_fill_beethoven7_fullperf_credits.sql",
        438,
        [
            "베토벤 교향곡 7번(438) 전곡 시범 묶음의 빠진 악단 크레딧.",
            "묶음(PR #189)은 운영에 적재됐다. " + LOADED_NOTE,
            "",
            "근거(영상 설명 원문):",
            "  fWGCB81TFPQ 오로스코에스트라다 (hr-Sinfonieorchester 공식)",
            "    \"hr-Sinfonieorchester – Frankfurt Radio Symphony ∙",  # noqa: RUF001
            "    Andrés Orozco-Estrada, Dirigent\"",
        ],
        [Credit("fWGCB81TFPQ", W, FRANKFURT, "orchestra", 1)],
        [],
    ),
    Bundle(
        "202612139811_fill_eroica_fullperf_credits.sql",
        77,
        [
            "베토벤 교향곡 3번 「영웅」(77) 전곡 시범 묶음의 빠진 악단 크레딧.",
            "묶음(PR #177)은 운영에 적재됐다. " + LOADED_NOTE,
            "",
            "근거(영상 설명 원문):",
            "  kwRVR-TmKYw 헤레베허 (AVROTROS Klassiek 공식) \"door de Radio Kamer Filharmonie",
            "    o.l.v. Philippe Herreweghe. Opgenomen/recorded: 20 februari 2011\".",
            "    2005~2013 의 Netherlands Radio Chamber Philharmonic(Q2369632)이다.",
            "  RkP33esCi5g 번스타인 영상은 설명에 악단이 없어 넣지 않는다.",
        ],
        [Credit("kwRVR-TmKYw", W, "Q2369632", "orchestra", 1)],
        [],
    ),
]
# 아직 운영에 적재되지 않은 묶음의 작품.
# 이 작품 SQL 은 pending/ 에 두고 적재 뒤 migrations/ 로 옮긴다.
NOT_LOADED: set[int] = set()


def q(value: str | None) -> str:
    return "NULL" if value is None else "'" + value.replace("'", "''") + "'"


def comment(lines: list[str]) -> str:
    return "\n".join(("-- " + line).rstrip() for line in lines) + "\n"


def wd_identifiers(qid: str) -> list[Identifier]:
    ids: list[Identifier] = [("wikidata", qid)]
    stored = WD[qid]["ids"]
    assert isinstance(stored, dict)
    for namespace, values in stored.items():
        for value in values:
            if (qid, namespace, value) not in DROP:
                ids.append((namespace, value))
    return ids


def entity_id(ids: list[Identifier]) -> str:
    keys = sorted(f"{namespace}:{value}" for namespace, value in ids)
    return str(uuid5(NAMESPACE_URL, "classicmap-entity:" + "|".join(keys)))


def name_sql(entity: str, locale: str, value: str) -> str:
    return f"""INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT {q(entity)}, '{locale}', 'canonical', {q(value)}, {q(value.lower())}, 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = {q(entity)} AND existing.locale = '{locale}'
      AND existing.name_kind = 'canonical'
);"""


def artist_sql(entity: str, row: Entity) -> str:
    values = ", ".join([
        q(row.ko), q(row.en), q(row.category), q(row.tier), q(row.birth), q(row.nationality),
        q(entity),
    ])
    return f"""INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT {values}, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = {q(entity)}
);"""


def new_entity_sql(row: Entity, ids: list[Identifier]) -> str:
    entity = entity_id(ids)
    union = "\n    UNION ALL ".join(
        f"SELECT {q(entity)} AS a, {q(namespace)} AS n, {q(value)} AS v"
        for namespace, value in sorted(ids)
    )
    parts = [
        f"""INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT {q(entity)}, '{row.kind}', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = {q(entity)}
);""",
        name_sql(entity, "en", row.en),
        name_sql(entity, "ko", row.ko),
        f"""INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    {union}
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);""",
        artist_sql(entity, row),
    ]
    return "\n".join(parts)


def credit_sql(piece: int, rows: list[Credit]) -> str:
    selects = []
    for index, row in enumerate(rows):
        if index == 0:
            selects.append(
                f"SELECT {q(row.video)} AS video, {q(row.namespace)} AS ns, "
                f"{q(row.external_id)} AS ext, {q(row.role)} AS role_code, "
                f"{row.order} AS display_order"
            )
        else:
            selects.append(
                f"SELECT {q(row.video)}, {q(row.namespace)}, {q(row.external_id)}, "
                f"{q(row.role)}, {row.order}"
            )
    union = "\n    UNION ALL ".join(selects)
    return f"""INSERT INTO performance_credits
    (performance_source_id, artist_id, role_code, is_primary, display_order)
SELECT source.id, artist.id, incoming.role_code, 0, incoming.display_order
FROM (
    {union}
) incoming
JOIN performance_sources source ON source.provider_video_id = incoming.video
JOIN external_identifiers identifier
  ON identifier.namespace = incoming.ns AND identifier.external_id = incoming.ext
JOIN artists artist ON artist.authority_entity_id = identifier.authority_entity_id
WHERE EXISTS (
    SELECT 1 FROM performances performance
    WHERE performance.performance_source_id = source.id AND performance.piece_id = {piece}
)
AND NOT EXISTS (
    SELECT 1 FROM (
        SELECT performance_source_id, artist_id, role_code FROM performance_credits
    ) existing
    WHERE existing.performance_source_id = source.id
      AND existing.artist_id = artist.id
      AND existing.role_code = incoming.role_code
);"""


def bump_orchestra_sql(piece: int, video: str, orchestra_qid: str) -> str:
    """지휘자 없이 1번에 있던 악단을 2번으로 미룬다. 지금 값이 1이고 지휘자 크레딧이 없을 때만."""
    return f"""-- {video} 기존 악단을 1에서 2로 미룬다. 지휘자 크레딧을 넣기 전에 돌아야 한다.
UPDATE performance_credits credit
JOIN performance_sources source ON source.id = credit.performance_source_id
JOIN artists artist ON artist.id = credit.artist_id
JOIN external_identifiers identifier
  ON identifier.authority_entity_id = artist.authority_entity_id
 AND identifier.namespace = 'wikidata' AND identifier.external_id = {q(orchestra_qid)}
SET credit.display_order = 2
WHERE source.provider_video_id = {q(video)}
  AND credit.role_code = 'orchestra'
  AND credit.display_order = 1
  AND EXISTS (
      SELECT 1 FROM performances performance
      WHERE performance.performance_source_id = source.id AND performance.piece_id = {piece}
  )
  AND NOT EXISTS (
      SELECT 1 FROM (SELECT performance_source_id, role_code FROM performance_credits) existing
      WHERE existing.performance_source_id = source.id AND existing.role_code = 'conductor'
  );"""


FACES_HEADER = [
    "202612139801 에서 넣은 지휘자·악단 가운데 Wikidata P18 사진이 있는 다섯 곳의 얼굴 그림.",
    "원본: seed_pipeline/curation/credits-fullperf-2026-12-12/artist-faces.jsonl (make_sql.py).",
    "202611110102 와 같은 방식이다. image_url 이 비었을 때만 채우고, 출처는 entity_images",
    "'profile' 에 지은이·라이선스(Wikimedia Commons 자유 라이선스)로 남긴다.",
    "연주자 id 는 운영에서 새로 매겨지므로 authority_entity_id 로 찾는다.",
    "한 장씩 눈으로 확인했다. 장한나(주인공이 협연 피아니스트인 사진)·알티노글루(얼굴이 안 보임)·",
    "바르샤바 필·톤할레(1900년대 흑백 사진)는 뺐다. 나머지는 P18 이 없다.",
]


def faces_sql(rows: list[dict[str, object]]) -> str:
    entity_by_qid = {row.key: entity_id(wd_identifiers(row.key)) for row in ENTITIES}
    entity_by_qid["Q598715"] = VARSOVIA_ENTITY
    english_by_qid = {row.key: row.en for row in ENTITIES}
    english_by_qid["Q598715"] = "Sinfonia Varsovia"
    parts = [comment(FACES_HEADER)]
    for face in rows:
        qid = str(face["qid"])
        url = str(face["url"])
        assert url.startswith("https://upload.wikimedia.org/") and "?" not in url, face
        assert str(face["license"]).startswith("CC BY") or face["license"] == "Public domain"
        entity = entity_by_qid[qid]
        parts.append(f"""-- {english_by_qid[qid]} ({qid})
UPDATE artists SET image_url = {q(url)}
WHERE authority_entity_id = {q(entity)} AND english_name = {q(english_by_qid[qid])}
  AND (image_url IS NULL OR image_url = '');
INSERT INTO entity_images
    (authority_entity_id, image_kind, source_url, file_url, author, license, license_url,
     credit_line, is_primary, editorial_status)
SELECT entity.authority_entity_id, 'profile', {q(str(face["sourceUrl"]))}, {q(url)},
    {q(str(face["author"]))}, {q(str(face["license"]))}, {q(str(face["licenseUrl"]))}, NULL,
    TRUE, 'PUBLISHED'
FROM artists entity
WHERE entity.authority_entity_id = {q(entity)} AND entity.image_url = {q(url)}
  AND NOT EXISTS (
      SELECT 1 FROM entity_images existing
      WHERE existing.authority_entity_id = entity.authority_entity_id
        AND existing.file_url = {q(url)}
  );""")
    return "\n\n".join(parts) + "\n"


def main(out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    pending = out / "pending"
    pending.mkdir(exist_ok=True)

    blocks = [comment(ARTIST_HEADER)]
    for row in ENTITIES:
        blocks.append(f"-- {row.en} ({row.key})\n" + new_entity_sql(row, wd_identifiers(row.key)))
    blocks.append(
        f"-- {HKARTE.en} (musicbrainz {HKARTE_MBID[:8]}…)\n"
        + new_entity_sql(HKARTE, [("musicbrainz_artist", HKARTE_MBID)])
    )
    varsovia = Entity(
        "Q598715", E, "신포니아 바르소비아", "Sinfonia Varsovia", "orchestra", "B", None, "Poland"
    )
    blocks.append(
        "-- Sinfonia Varsovia (Q598715): 기존 엔티티에 artists 행과 한국어 이름만\n"
        + name_sql(VARSOVIA_ENTITY, "ko", varsovia.ko)
        + "\n"
        + artist_sql(VARSOVIA_ENTITY, varsovia)
    )
    artists_file = out / "202612139801_add_fullperf_missing_conductors_orchestras.sql"
    artists_file.write_text("\n\n".join(blocks) + "\n", encoding="utf-8")

    # UPDATE 는 지휘자 INSERT 보다 먼저 와야 「지휘자 없음」 조건이 맞다.
    loaded = [comment(LOADED_HEADER), bump_orchestra_sql(198, "1-YiERbdGsQ", "Q1062617")]
    for piece, rows in LOADED:
        loaded.append(f"-- 작품 {piece}\n" + credit_sql(piece, rows))
    loaded_file = out / "202612139802_fill_loaded_fullperf_credits.sql"
    loaded_file.write_text("\n\n".join(loaded) + "\n", encoding="utf-8")

    for bundle in BUNDLES:
        parts = [comment(bundle.header)]
        parts += [bump_orchestra_sql(bundle.piece, video, qid) for video, qid in bundle.bumps]
        parts.append(credit_sql(bundle.piece, bundle.credits))
        target = pending if bundle.piece in NOT_LOADED else out
        (target / bundle.filename).write_text("\n\n".join(parts) + "\n", encoding="utf-8")

    faces_path = HERE / "artist-faces.jsonl"
    if faces_path.exists():
        with faces_path.open(encoding="utf-8") as handle:
            faces = [json.loads(line) for line in handle if line.strip()]
        faces_file = out / "202612139812_fill_fullperf_artist_faces.sql"
        faces_file.write_text(faces_sql(faces), encoding="utf-8")


if __name__ == "__main__":
    main(Path(sys.argv[1]))
