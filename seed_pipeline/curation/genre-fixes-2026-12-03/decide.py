# ruff: noqa: E501 — 근거 표의 긴 줄은 한 줄로 둔다.
"""12/3 갈래 손질(F7 피아졸라·F8 낭독과 음악·진위 의심 숨김)의 판정과 마이그레이션 생성.

입력(모두 src/, 네트워크를 쓰지 않는다):
- piazzolla_pieces.tsv · piazzolla_mbids.tsv: 운영 읽기 덤프(12/3)의 피아졸라(composer 99) 작품 전체와 MBID.
- piazzolla_mb_works.jsonl.gz: 그 MBID 284개의 MusicBrainz work(inc=artist-rels+work-rels+tags+genres) 원문.
- es_wiki_composiciones_piazzolla.txt: es.wikipedia 「Anexo:Composiciones de Astor Piazzolla」 위키텍스트(편성별 절).
- en_wiki_summit_tracklist.txt: en.wikipedia 「Summit (album)」 트랙 목록(피아졸라·멀리건 1974, 연주 음반).

출력: decisions.tsv(피아졸라 줄마다 판정·근거)와 migrations/20261203400{1..4}_*.sql.

사용(seed_pipeline 에서): uv run python curation/genre-fixes-2026-12-03/decide.py
"""

from __future__ import annotations

import csv
import gzip
import json
import re
import unicodedata
from dataclasses import dataclass
from pathlib import Path

HERE = Path(__file__).resolve().parent
SRC = HERE / "src"
MIGRATIONS = HERE.parents[2] / "migrations"
PIAZZOLLA = 99
SONG_PREFIX = re.compile(r"^가곡 <(.+)>$")


def null(value: str) -> str:
    return "" if value == "NULL" else value


def key(text: str) -> str:
    """제목 비교용: 악센트·대소문자·띄어쓰기·문장부호를 뺀다."""
    text = unicodedata.normalize("NFKD", text)
    text = "".join(ch for ch in text if not unicodedata.combining(ch))
    return re.sub(r"[^0-9a-z]", "", text.casefold())


def sql_str(text: str) -> str:
    return "'" + text.replace("\\", "\\\\").replace("'", "''") + "'"


# ------------------------------------------------------------------ es 위키 편성별 절
def wiki_sections() -> dict[str, str]:
    """es 위키 목록의 곡 이름 → 절 이름(Quinteto, Conjunto electrónico, Tango canción, Música para orquesta, Piano …)."""
    out: dict[str, str] = {}
    section = ""
    for line in (
        (SRC / "es_wiki_composiciones_piazzolla.txt").read_text(encoding="utf-8").splitlines()
    ):
        head = re.match(r"^==\s*(.+?)\s*==$", line)
        if head:
            section = head.group(1)
            continue
        item = re.match(r"^\*\s*(.+)$", line)
        if not item or line.startswith("*#"):
            continue
        name = re.sub(r"\[\[(?:[^|\]]*\|)?([^\]]+)\]\]", r"\1", item.group(1)).strip()
        out.setdefault(key(name), section)
        # 「Camorra 」·「Tango diablo」처럼 표기만 다른 이름
    aliases = {
        "tangodiablo": "tangodeldiablo",
        "chinchin": "chinchin",
        "contrabajissimo": "contrabajisimo",
        "milongatres": "milongaparatres",
        "tristezadeundoblea": "tristezasdeundoblea",
        "michelangelo70": "michelangelo70",
        "camorra": "camorrai",
        "decarisimo": "decarisimo",
    }
    for src, dst in aliases.items():
        if src in out:
            out.setdefault(dst, out[src])
    return out


def summit_tracks() -> set[str]:
    text = (SRC / "en_wiki_summit_tracklist.txt").read_text(encoding="utf-8")
    return {key(m.group(1)) for m in re.finditer(r'^#\s*"([^"]+)"', text, re.M)}


# ------------------------------------------------------------------ MusicBrainz
@dataclass
class Mb:
    languages: set[str]
    writers: list[str]
    disambiguation: str


def mb_facts() -> dict[int, Mb]:
    works = {}
    with gzip.open(SRC / "piazzolla_mb_works.jsonl.gz", "rt", encoding="utf-8") as handle:
        for line in handle:
            row = json.loads(line)
            works[row["mbid"]] = row["work"]
    out: dict[int, Mb] = {}
    with (SRC / "piazzolla_mbids.tsv").open(encoding="utf-8") as handle:
        for row in csv.DictReader(handle, delimiter="\t"):
            langs: set[str] = set()
            writers: list[str] = []
            dis: list[str] = []
            for mbid in [m for m in null(row["mbids"]).split(",") if m]:
                work = works.get(mbid) or {}
                langs |= set(
                    work.get("languages") or ([work["language"]] if work.get("language") else [])
                )
                writers += [
                    r["artist"]["name"]
                    for r in work.get("relations", [])
                    if r.get("type") in ("lyricist", "librettist", "writer")
                ]
                if work.get("disambiguation"):
                    dis.append(work["disambiguation"])
            out[int(row["id"])] = Mb(langs, writers, "; ".join(dis))
    return out


# ------------------------------------------------------------------ 손 판정 (근거를 적는다)
# 갈래가 빈 142곡 중 편성을 확인한 곡. 나머지는 F7 추천(자기 5중주·8중주로 쓴 탱고 → 실내악)대로 chamber_other.
NULL_FIXED: dict[int, tuple[str, str, str]] = {
    2126: ("orchestral", "orchestral_other", "es 위키 「Música para orquesta」"),
    2164: ("orchestral", "orchestral_other", "es 위키 「Música para orquesta」, MB 악장 3개"),
    1266: (
        "concerto",
        "concertante",
        "MB 악장 녹음 제목 「Tres tangos para bandoneón y orquesta」(음반 Concierto para bandoneón / Tres tangos)",
    ),
    2855: ("piano", "character", "es 위키 「Piano」"),
    2236: ("piano", "prelude_fugue", 'es 위키 「Piano」(Preludio "1953")'),
    1942: (
        "chamber",
        "string_quartet",
        "MB 설명 「for string quartet」, es 위키 「Música de cámara」",
    ),
    2310: ("chamber", "solo", "es 위키 「Guitarra」 Cinco piezas para guitarra(악장 이름 같음)"),
    2491: (
        "vocal",
        "melodrama",
        "MB 설명 「poema musical」, 보르헤스 글(writer) 낭독 — F8 낭독과 음악",
    ),
    32884: ("vocal", "song", "es 위키 「Tango canción」"),
}
# 갈래가 빈 142곡 중 노래·영화음악일 수 있는데 근거를 못 찾은 곡: 그대로 '기타'(F10 LLM 확인으로 넘김).
NULL_UNDECIDED: dict[int, str] = {
    1404: "제목이 노래(canción), 편성 근거 없음",
    2419: "가사 여부 근거 없음",
    2517: "가사 여부 근거 없음",
    1481: "MB 녹음에 「Milonga sin palabras」와 「Palabras」가 섞임",
    1724: "가사 여부 근거 없음",
    1702: "프랑스어 제목, 가사 여부 근거 없음",
    2755: "프랑스어 제목, 가사 여부 근거 없음",
    1323: "이탈리아어 제목, 가사 여부 근거 없음",
    1700: "포르투갈어 제목, 가사 여부 근거 없음",
    2181: "포르투갈어 제목, 가사 여부 근거 없음",
    32896: "프랑스어 제목, 가사 여부 근거 없음",
    2259: "페레르 노래로 알려졌지만 MB·위키 근거 없음",
    1999: "페레르 노래로 알려졌지만 MB·위키 근거 없음",
    2281: "페레르 노래로 알려졌지만 MB·위키 근거 없음",
    2643: "제목이 영화 「Enrico IV」(1984), 사운드트랙인지 근거 없음",
}
# 성악 84곡 중 MB 가 가사 없다(zxx)고 하거나 언어가 비었지만 노래로 남겨 둔 곡.
VOCAL_UNDECIDED: dict[int, str] = {
    2394: "MB 는 zxx 지만 페레르 시 낭송곡으로 알려짐 — 근거끼리 엇갈려 그대로 둠",
    653: "MB 언어 없음, 위키 목록에 없음",
}
# 성악 84곡 중 다른 작품과 같은 곡: 「Hommage à Liège」 이중 협주곡(1526)과 악장 셋이 같다.
DUPLICATE_OF: dict[int, int] = {1245: 1526}


@dataclass
class Decision:
    piece_id: int
    title: str
    old_genre: str
    old_form: str
    new_title: str
    genre: str
    form: str
    hide: str
    action: str
    evidence: str


def piazzolla() -> list[Decision]:
    facts = mb_facts()
    wiki = wiki_sections()
    summit = summit_tracks()
    out: list[Decision] = []
    with (SRC / "piazzolla_pieces.tsv").open(encoding="utf-8") as handle:
        rows = list(csv.DictReader(handle, delimiter="\t", quoting=csv.QUOTE_NONE))
    for row in rows:
        if null(row["hidden_reason"]):
            continue
        pid = int(row["id"])
        genre, form, title = null(row["genre"]), null(row["form_key"]), row["title"]
        if genre not in ("", "vocal") or (genre == "vocal" and form == "sacred"):
            continue
        mb = facts.get(pid, Mb(set(), [], ""))
        lyrics = bool(mb.languages - {"zxx"}) or bool(mb.writers)
        wordless = mb.languages == {"zxx"} and not mb.writers
        section = wiki.get(key(row["title_en"]), "")
        mb_note = f"MB 언어={','.join(sorted(mb.languages)) or '없음'} 작사={';'.join(mb.writers) or '없음'}"
        base = Decision(pid, title, genre, form, title, genre, form, "", "", mb_note)
        match = SONG_PREFIX.match(title)
        plain = match.group(1) if match else title
        if pid in DUPLICATE_OF:
            other = DUPLICATE_OF[pid]
            base.new_title, base.genre, base.form, base.hide = (
                plain,
                "concerto",
                "other_concerto",
                "duplicate",
            )
            base.action = "duplicate"
            base.evidence = f"{other} 「Hommage à Liège」 이중 협주곡과 악장 셋(Introducción·Milonga·Tango)이 같음; {mb_note}"
        elif genre == "vocal":
            if lyrics:
                base.action = "keep_song"
                if section == "Tango canción":
                    base.evidence += "; es 위키 「Tango canción」"
            elif pid in VOCAL_UNDECIDED:
                base.action = "undecided"
                base.evidence = VOCAL_UNDECIDED[pid] + "; " + mb_note
            elif (
                wordless
                or section in ("Quinteto", "Conjunto electrónico")
                or key(row["title_en"]) in summit
            ):
                why = []
                if wordless:
                    why.append("MB 가사 없음(zxx)")
                if section in ("Quinteto", "Conjunto electrónico"):
                    why.append(f"es 위키 「{section}」")
                if key(row["title_en"]) in summit:
                    why.append("Summit(1974) 연주 음반 트랙")
                base.new_title, base.genre, base.form = plain, "chamber", "chamber_other"
                base.action = "vocal_to_chamber"
                base.evidence = "; ".join(why) + "; " + mb_note
            else:
                base.action = "undecided"
                base.evidence = "근거 없음; " + mb_note
        else:  # 갈래 빈 142곡
            if pid in NULL_FIXED:
                base.genre, base.form, base.evidence = (
                    NULL_FIXED[pid][0],
                    NULL_FIXED[pid][1],
                    NULL_FIXED[pid][2] + "; " + mb_note,
                )
                base.action = "fill_" + base.genre
            elif lyrics:
                base.genre, base.form, base.action = "vocal", "song", "fill_vocal"
            elif pid in NULL_UNDECIDED:
                base.action = "undecided"
                base.evidence = NULL_UNDECIDED[pid] + "; " + mb_note
            else:
                reason = "F7 추천(탱고 5중주·8중주 곡 → 실내악)"
                if section:
                    reason += f"; es 위키 「{section}」"
                base.genre, base.form, base.action = "chamber", "chamber_other", "fill_chamber"
                base.evidence = reason + "; " + mb_note
        out.append(base)
    return out


# ------------------------------------------------------------------ SQL
HEADER = """-- 생성: seed_pipeline/curation/genre-fixes-2026-12-03/decide.py (손으로 고치지 않는다)
-- 근거: seed_pipeline/curation/genre-fixes-2026-12-03/README.md · decisions.tsv
-- 지금 값이 덤프 때 값일 때만 바꾼다(다른 작업이 먼저 고쳤으면 건드리지 않는다). 두 번 넣어도 같다.
"""


def guard_title(old: str) -> str:
    return f"title = {sql_str(old)}"


def piazzolla_sql(decisions: list[Decision]) -> str:
    lines = [
        HEADER,
        "-- F7 피아졸라(composer 99): 갈래 빈 탱고는 실내악, 기악곡에 붙은 「가곡 <…>」 제목·성악 갈래를 바로잡는다.",
        "-- 성악으로 잘못 들어간 까닭: MusicBrainz 가 탱고 기악곡 다수를 work type 'Song' 으로 적어 두었고,",
        "-- 4차 자동 카탈로그(auto_catalog.py, 202610120054)가 그 유형을 「가곡 <원제>」 제목으로, 형식 분류(classify.py, 202611072102)가",
        "-- 그 제목·유형을 vocal/song 으로 옮겼다.",
        "",
    ]
    for d in decisions:
        if d.action in ("keep_song", "undecided"):
            continue
        old_genre = f"genre = {sql_str(d.old_genre)}" if d.old_genre else "genre IS NULL"
        old_form = f"form_key = {sql_str(d.old_form)}" if d.old_form else "form_key IS NULL"
        sets = [f"genre = {sql_str(d.genre)}", f"form_key = {sql_str(d.form)}"]
        if d.new_title != d.title:
            sets.insert(0, f"title = {sql_str(d.new_title)}")
        lines.append(
            f"-- {d.piece_id} {d.title} → {d.genre}/{d.form}{' (숨김 ' + d.hide + ')' if d.hide else ''}: {d.evidence}"
        )
        lines.append(f"UPDATE pieces SET {', '.join(sets)}, editor_locked = 1")
        lines.append(
            f"WHERE id = {d.piece_id} AND composer_id = {PIAZZOLLA} AND {guard_title(d.title)} AND {old_genre} AND {old_form};"
        )
        if d.hide:
            lines.append(f"UPDATE pieces piece SET piece.hidden_reason = {sql_str(d.hide)}")
            lines.append(
                f"WHERE piece.id = {d.piece_id} AND piece.composer_id = {PIAZZOLLA} AND piece.hidden_reason IS NULL"
            )
            lines.append(
                "  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)"
            )
            lines.append(
                "  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);"
            )
        lines.append("")
    return "\n".join(lines)


# F8: 낭독과 음악(멜로드라마). 11/17 fill.py 가 「범위 밖: 멜로드라마」로 남긴 29줄.
MELODRAMA = {
    28228: (30, "멜로드라마 <Lenore>"),
    28229: (30, "멜로드라마 <Vor hundert Jahren>"),
    28230: (30, "멜로드라마 <Der traurige Mönch>"),
    28231: (30, "멜로드라마 <Des toten Dichters Liebe>"),
    28232: (30, "멜로드라마 <Der blinde Sänger>"),
    15376: (117, "멜로드라마 <베르글리오트>"),
    31553: (68, "멜로드라마 <스뇌프리드>"),
    31554: (68, "멜로드라마 <울루강의 얼음 깨짐>"),
    31705: (68, "멜로드라마 <외로운 스키 자국>"),
    31712: (68, "멜로드라마 <백작 부인의 초상>"),
    31738: (68, "멜로드라마 <질투의 밤>"),
    31751: (68, "멜로드라마 <물의 요정> A♭장조"),
    31754: (68, "멜로드라마 <O, om du sett>"),
    31804: (68, "멜로드라마 <Trånaden>"),
    24319: (393, "Die Weise von Liebe und Tod des Cornets Christoph Rilke"),
}
PERSEPHONE = (31893, 81, "멜로드라마 <페르세포네>")
ULLMANN_PARTS = [
    23327,
    23530,
    23630,
    23939,
    23947,
    24042,
    24101,
    24770,
    25206,
    25227,
    25484,
    25823,
    25868,
]
ULLMANN_TITLE = "Die Weise von Liebe und Tod des Cornets Christoph Rilke: "


def form_sql() -> str:
    return (
        HEADER
        + """-- F8: 성악 안에 '낭독과 음악'(멜로드라마) 형식을 더한다. 배우가 시를 읽고 피아노·관현악이 받쳐 주는 곡이에요.
-- 성악 형식 순서: 가곡 10 … 민요 편곡 80, 이 형식 90, 그 밖의 성악 999.
INSERT IGNORE INTO piece_forms (form_key, genre, name_ko, sort_order) VALUES
    ('melodrama', 'vocal', '낭독과 음악', 90);
"""
    )


def melodrama_sql() -> str:
    lines = [
        HEADER,
        "-- F8: 리스트 5·그리그 1·시벨리우스 8·울만 전곡 1 → 성악/낭독과 음악. 스트라빈스키 「페르세포네」(무대용 멜로드라마) → 무대.",
        "-- 울만 「기수 크리스토프 릴케의 사랑과 죽음의 노래」의 부분 줄 13줄은 전곡 줄(24319)과 겹쳐서 숨긴다(지우지 않음).",
        "-- 부분 줄을 전곡의 곡(piece_parts)으로 잇지 않는 까닭: 이으면 곡 줄이 자기 링크 대신 이어진 작품 링크를 써서 링크가 사라진다(202611170001 과 같음).",
        "",
    ]
    for pid, (cid, title) in MELODRAMA.items():
        lines.append("UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'")
        lines.append(
            f"WHERE id = {pid} AND composer_id = {cid} AND title = {sql_str(title)} AND genre IS NULL AND form_key IS NULL;"
        )
    pid, cid, title = PERSEPHONE
    lines.append("UPDATE pieces SET genre = 'stage', form_key = 'stage_other'")
    lines.append(
        f"WHERE id = {pid} AND composer_id = {cid} AND title = {sql_str(title)} AND genre IS NULL AND form_key IS NULL;"
    )
    lines.append("")
    ids = ", ".join(str(i) for i in ULLMANN_PARTS)
    lines.append("UPDATE pieces piece SET piece.hidden_reason = 'duplicate'")
    lines.append(f"WHERE piece.id IN ({ids}) AND piece.composer_id = 393")
    lines.append(
        f"  AND piece.title LIKE {sql_str(ULLMANN_TITLE + '%')} AND piece.hidden_reason IS NULL"
    )
    lines.append(
        "  AND EXISTS (SELECT 1 FROM (SELECT id FROM pieces WHERE id = 24319 AND hidden_reason IS NULL) whole)"
    )
    lines.append(
        "  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)"
    )
    lines.append(
        "  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);"
    )
    lines.append("")
    return "\n".join(lines)


# 진위 의심 숨김: 출처가 다른 작곡가 작품이라고 적은 곡만. 근거는 README 「진위 의심」 표.
DOUBTFUL = [
    (27235, 16, "미뉴에트 F#장조", "Hob. IX:26 — sv.wikipedia 「Ej av Haydn utan av Kirnberger」"),
    (
        27344,
        16,
        "피아노 연탄 파르티타 F장조",
        "Hob. XVIIa:2 — de.wikipedia 「Fehlzuschreibung: Stammt nicht von Haydn」",
    ),
    (
        27282,
        16,
        "피아노 3중주 4번 F장조",
        "Hob. XV:39 — sv.wikipedia 「troligen ej autentisk」, en·IMSLP 「arrangement of other works」",
    ),
    (
        29345,
        10,
        "카논 <L'épouse entre deux draps>",
        "RCT 18bis — fr.wikipedia 「attribué à François Couperin」",
    ),
    (
        29338,
        10,
        "클라브생 곡 <Les petits marteaux>",
        "RCT 12bis — en.wikipedia 「has also been attributed to him」",
    ),
]


def doubtful_sql() -> str:
    lines = [
        HEADER,
        "-- 진위 의심 작품 숨김(hidden_reason 'unverified', 지우지 않음). 출처가 다른 사람 작품이거나 진짜가 아닐 것이라고 적은 곡만.",
        "-- 비교 구간이 있거나 다른 작품의 곡이 가리키면 숨기지 않는다. 작품 카드(composer_highlights)는 이 다섯 곡에 없다.",
        "",
    ]
    for pid, cid, title, why in DOUBTFUL:
        lines.append(f"-- {pid} {why}")
        lines.append("UPDATE pieces piece SET piece.hidden_reason = 'unverified'")
        lines.append(
            f"WHERE piece.id = {pid} AND piece.composer_id = {cid} AND piece.title = {sql_str(title)}"
        )
        lines.append("  AND piece.hidden_reason IS NULL")
        lines.append(
            "  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)"
        )
        lines.append(
            "  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);"
        )
        lines.append("")
    return "\n".join(lines)


def main() -> None:
    decisions = piazzolla()
    with (HERE / "decisions.tsv").open("w", encoding="utf-8", newline="") as handle:
        writer = csv.writer(handle, delimiter="\t", lineterminator="\n")
        writer.writerow(
            [
                "piece_id",
                "title",
                "old_genre",
                "old_form",
                "action",
                "new_title",
                "genre",
                "form",
                "hidden",
                "evidence",
            ]
        )
        for d in decisions:
            writer.writerow(
                [
                    d.piece_id,
                    d.title,
                    d.old_genre,
                    d.old_form,
                    d.action,
                    d.new_title,
                    d.genre,
                    d.form,
                    d.hide,
                    d.evidence,
                ]
            )
    files = {
        "202612034001_add_melodrama_form.sql": form_sql(),
        "202612034002_fix_piazzolla_genres.sql": piazzolla_sql(decisions),
        "202612034003_fill_melodrama_genres.sql": melodrama_sql(),
        "202612034004_hide_doubtful_attributions.sql": doubtful_sql(),
    }
    for name, text in files.items():
        (MIGRATIONS / name).write_text(text.rstrip("\n") + "\n", encoding="utf-8")
    counts: dict[str, int] = {}
    for d in decisions:
        counts[d.action] = counts.get(d.action, 0) + 1
    print(json.dumps(counts, ensure_ascii=False, sort_keys=True))


if __name__ == "__main__":
    main()
