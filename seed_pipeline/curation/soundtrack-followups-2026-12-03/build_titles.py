# ruff: noqa: E501 — SQL 줄과 한국어 설명은 한 줄로 둔다.
"""#111 사운드트랙 음반 41장의 후속 SQL 두 개를 만든다(네트워크 없음).

1. <out1> 겹친 큐 잇기: 새 음반에 이름만 들어간 트랙 중 같은 MB 작품이 목록 맨 위에 따로 보이는 곡(overlaps.tsv)을
   그 트랙 part 의 linked_piece_id 로 잇는다. part 링크가 NULL 이고, 그 작품을 아직 아무 part 도 가리키지 않을 때만.
2. <out2> 안 곡 제목: 음반 안 곡을 6차·#86 과 같은 꼴로 바꾼다.
   한국어 「<음반 제목> 중 "<트랙>"」, 영어 「<영화 원제>: <트랙>」. 트랙은 part 이름에서 음반 이름 머리를 뗀 것.
   덤프(src/parts.tsv) 때 제목·영어 제목이 지금도 그대로이고 그 음반 part 가 이 작품을 가리킬 때만 바꾼다.
   바꾸기 전 제목(과 다르면 영어 제목)은 piece_aliases 에 별칭(locale und, 한글이면 ko)으로 남겨 검색에 걸리게 한다.

사용(seed_pipeline 에서): uv run python curation/soundtrack-followups-2026-12-03/build_titles.py <out1> <out2>
"""

import csv
import os
import re
import sys
from pathlib import Path

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "catalog-wave6-2026-11-10", "tools"))
import film_catalog as fc  # type: ignore[import-not-found]  # noqa: E402

FROM_TAIL = re.compile(r"\s*\((?:from|aus|de|du)\b[^()]*(?:\([^()]*\)[^()]*)*\)$", re.I)


def q(text: str | None) -> str:
    if text is None:
        return "NULL"
    return "'" + text.replace("\\", "\\\\").replace("'", "''") + "'"


def tsv(path: str) -> list[dict[str, str]]:
    text = Path(path).read_text(encoding="utf-8")
    return [
        r
        for r in csv.DictReader(text.splitlines(), delimiter="\t", quoting=csv.QUOTE_NONE)
        if not next(iter(r.values()), "").startswith("#")
    ]


def film_of(title_en: str) -> str:
    film = str(fc.film_title(title_en))
    return re.sub(r"\s*\((?:Original )?Soundtrack\)$", "", film).strip() or title_en


def track_of(name: str, album_en: str, film: str) -> str:
    out = str(fc.track_name(str(fc.track_name(name, album_en)), film)).strip()
    # 「“For Your Own Benefit”」처럼 트랙 이름 전체가 따옴표면 떼어 「중 "…"」 안에서 겹치지 않게 한다
    if len(out) > 2 and out[0] in "\"“'‘" and out[-1] in "\"”'’":  # noqa: RUF001
        out = out[1:-1].strip()
    return out


def eq(column: str, value: str) -> str:
    return f"{column} IS NULL" if value == "NULL" else f"{column} = {q(value)}"


def main() -> None:
    albums = {r["id"]: r for r in tsv(os.path.join(HERE, "src", "albums.tsv"))}
    parts = tsv(os.path.join(HERE, "src", "parts.tsv"))
    overlaps = tsv(os.path.join(HERE, "overlaps.tsv"))
    # 겹친 큐는 1 이 잇고 나면 2 에서 제목도 바꾼다(덤프 때 제목으로 맞춘다)
    linked_after = {o["part_id"]: o for o in overlaps}

    head1 = """-- #111 사운드트랙 음반의 겹친 큐를 잇는다(12/3 후속 ②).
-- 새 음반에 이름만 들어간 트랙 중 같은 MusicBrainz 작품이 작곡가 목록 맨 위에 따로 보이던 곡을 그 트랙 part 에 잇는다.
-- 이으면 목록 맨 위에서 빠지고 음반을 펼치면 보인다. part 링크가 비어 있고, 그 작품을 아무 part 도 가리키지 않을 때만.
-- 갈래·형식 등 작품의 다른 칸은 건드리지 않는다. 근거: seed_pipeline/curation/soundtrack-followups-2026-12-03/README.md
"""
    lines1 = [head1]
    for o in overlaps:
        album = albums[o["album"]]
        lines1.append(
            f"-- {album['title']} · 「{o['name_en']}」 ← {o['piece']} 「{o['piece_title']}」: {o['note']}\n"
            f"UPDATE piece_parts part\nJOIN pieces album ON album.id = part.piece_id\n"
            f"SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = {o['piece']} AND linked.composer_id = {album['composer_id']})\n"
            f"WHERE part.id = {o['part_id']} AND part.piece_id = {o['album']} AND album.composer_id = {album['composer_id']}\n"
            f"  AND part.linked_piece_id IS NULL\n"
            f"  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = {o['piece']}) taken);\n"
        )
    Path(sys.argv[1]).write_text("\n".join(lines1), encoding="utf-8")

    head2 = """-- #111 사운드트랙 음반 안 곡의 제목을 6차 음반 묶음·#86 과 같은 꼴로 바꾼다(12/3 후속 ①).
-- 한국어 「<음반 제목> 중 "<트랙>"」, 영어 「<영화 원제>: <트랙>」(예: 「영화 <전쟁의 안개> 사운드트랙 중 "Abandonment"」).
-- 이 곡들의 잠금은 4·5차 자동 카탈로그가 건 것이라, 덤프 때 제목·영어 제목이 지금도 그대로이고 그 음반의 part 가
-- 이 작품을 가리킬 때만 바꾼다(사람이 그사이 고친 제목은 그대로 둔다). 잠금은 그대로 둔다.
-- 바꾸기 전 제목은 piece_aliases 별칭으로 남겨 「Abandonment」로도 검색된다. 다시 넣어도 같다.
"""
    lines2 = [head2]
    done = 0
    for p in parts:
        child = p["linked_piece_id"]
        title, title_en = p["child_title"], p["child_title_en"]
        if child == "NULL":
            hit = linked_after.get(p["part_id"])
            if not hit:
                continue
            child, title, title_en = hit["piece"], hit["piece_title"], hit["piece_title_en"]
        album = albums[p["album"]]
        film = film_of(album["title_en"])
        # 곡 이름은 작품 자기 제목(MB 작품 이름)을 쓴다. 트랙 이름이 작품과 다른 음반이 있어서다
        # (「The Cold Room」 트랙 「Ghosts of the Past」 = 작품 「Decomposing by the Numbers」).
        # 자기 제목이 우리말로 지은 것(「가곡 <Fish Beach>」·「결혼식 탱고」)이면 트랙 이름을 쓴다.
        own = (
            title
            if not re.search(r"[가-힣]", title)
            else track_of(p["name_en"], album["title_en"], film)
        )
        track = FROM_TAIL.sub("", track_of(own, album["title_en"], film)).strip()
        new_ko = f'{album["title"]} 중 "{track}"'
        new_en = f"{film}: {track}"
        if title == new_ko and title_en == new_en:
            continue
        cid = album["composer_id"]
        guard = (
            f"piece.id = {child} AND piece.composer_id = {cid} AND {eq('piece.title', title)} AND {eq('piece.title_en', title_en)}\n"
            f"  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = {p['album']} AND part.linked_piece_id = piece.id)"
        )
        block = [f"-- {child}: {title} → {new_ko}"]
        olds = [title] + ([title_en] if title_en not in ("NULL", title) else [])
        for old in olds:
            locale = "ko" if re.search(r"[가-힣]", old) else "und"
            normalized = old.lower()
            block.append(
                "INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)\n"
                f"SELECT piece.id, '{locale}', 'alias', {q(old)}, {q(normalized)}, 0, 'manual', 1\nFROM pieces piece\nWHERE {guard}\n"
                f"AND NOT EXISTS (\n    SELECT 1 FROM piece_aliases alias\n    WHERE alias.piece_id = piece.id AND alias.locale = '{locale}' AND alias.alias_kind = 'alias' AND alias.normalized_value = {q(normalized)}\n);"
            )
        block.append(
            f"UPDATE pieces piece\nSET piece.title = {q(new_ko)}, piece.title_en = {q(new_en)}\nWHERE {guard};\n"
        )
        lines2.append("\n".join(block))
        done += 1
    Path(sys.argv[2]).write_text("\n".join(lines2), encoding="utf-8")
    print("overlaps", len(overlaps), "renamed", done)


if __name__ == "__main__":
    main()
