# ruff: noqa: E501 — SQL 줄과 한국어 설명은 한 줄로 둔다.
"""사운드트랙 음반 41장의 Apple Music·Spotify 앨범을 고르고 SQL 을 만든다(네트워크 없음, 후속 ③).

확실한 것만 고른다. 앨범 하나가 아래를 모두 채워야 한다.
- 아티스트(Apple artistName, Spotify 앨범 아티스트)나 앨범 이름(「Philip Glass: The Fog of War」)에 작곡가 성이 있다. 여러 작곡가 음반(「Practical Magic」)은 대신 우리 곡이 모두 트랙에 있어야 한다.
- 앨범 이름(괄호·꼬리를 뗀 것)에 영화 이름이 들어 있다(「Gattaca (Original Motion Picture Soundtrack)」 ⊃ 「Gattaca」).
- 편곡·커버·피아노판·「inspired by」·리믹스·싱글이 아니다.
- 우리 음반 part 이름의 절반 이상(곡이 셋 이하면 전부)이 앨범 트랙 이름과 맞는다(정규화해서 같거나 한쪽이 다른 쪽을 품음).
여럿이면 MusicBrainz url-rels 에 있는 앨범 → 맞는 트랙이 많은 앨범 → 먼저 나온 앨범.
빈 칸만 채운다(이미 링크가 있는 음반은 그대로).

입력: <작업 폴더>/links_raw.json(fetch_links.py), spotify_raw.json(fetch_spotify.py), src/albums.tsv, src/parts.tsv
출력: decisions.tsv, <out.sql>
사용(seed_pipeline 에서): uv run python curation/soundtrack-followups-2026-12-03/pick_links.py <작업 폴더> <out.sql>
"""

import csv
import json
import os
import re
import sys
import unicodedata
from pathlib import Path
from typing import Any

HERE = os.path.dirname(os.path.abspath(__file__))
SURNAME = {"93": "glass", "280": "nyman", "290": "kilar", "293": "muhly"}
BAD = re.compile(
    r"\b(arr\.?|arranged|cover|tribute|inspired|piano version|piano solo version|remix|karaoke|lullaby|relax|single)\b",
    re.I,
)


def norm(text: str) -> str:
    text = unicodedata.normalize("NFKD", text or "")
    text = "".join(c for c in text if not unicodedata.combining(c)).lower()
    text = text.replace("&", "and")
    return re.sub(r"[^0-9a-z]+", "", text)


def core(name: str) -> str:
    """앨범 이름에서 괄호·대괄호·「- Single」 같은 꼬리를 뗀다."""
    name = re.sub(r"\s*[\(\[][^\)\]]*[\)\]]", "", name or "")
    name = re.sub(r"\s+-\s+(single|ep)$", "", name, flags=re.I)
    return name


def track_hits(ours: list[str], theirs: list[str]) -> int:
    keys = [norm(re.sub(r"\s*\([^)]*\)", "", t)) for t in theirs]
    keys = [k for k in keys if k]
    hits = 0
    for name in ours:
        n = norm(re.sub(r"\s*\([^)]*\)", "", name))
        if n and any(n == k or (len(n) >= 6 and (n in k or k in n)) for k in keys):
            hits += 1
    return hits


TAIL_WORDS = r"soundtrack|score|music from|motion picture|bande originale"


def film_of(title_en: str) -> str:
    """음반 영어 제목에서 영화 이름: 사운드트랙 괄호 꼬리와 「: Original … Soundtrack」 꼬리만 뗀다(「Candyman: Farewell to the Flesh」는 그대로)."""
    title = re.sub(rf"\s*\([^()]*\b(?:{TAIL_WORDS})\b[^()]*\)\s*$", "", title_en, flags=re.I)
    title = re.sub(rf"\s*:\s*[^:]*\b(?:{TAIL_WORDS})\b[^:]*$", "", title, flags=re.I)
    return title.strip()


def tsv(path: str) -> list[dict[str, str]]:
    return list(
        csv.DictReader(
            Path(path).read_text(encoding="utf-8").splitlines(),
            delimiter="\t",
            quoting=csv.QUOTE_NONE,
        )
    )


def judge(
    cid: str, film: str, ours: list[str], name: str, artists: str, tracks: list[str]
) -> tuple[bool, int, str]:
    sur = SURNAME[cid]
    hits = track_hits(ours, tracks)
    need = len(ours) if len(ours) <= 3 else (len(ours) + 1) // 2
    if BAD.search(name):
        return False, hits, "편곡·커버·싱글 이름"
    if norm(film) not in norm(core(name)) and norm(core(name)) not in norm(film):
        return False, hits, "앨범 이름에 영화 이름 없음"
    if sur not in artists.lower() and sur not in name.lower() and hits < len(ours):
        return False, hits, "아티스트에 작곡가 없음"
    if hits < need:
        return False, hits, f"트랙 {hits}/{len(ours)}"
    return True, hits, f"트랙 {hits}/{len(ours)}"


def main() -> None:
    work = Path(sys.argv[1])
    raw: dict[str, Any] = json.loads((work / "links_raw.json").read_text(encoding="utf-8"))
    sp: dict[str, Any] = json.loads((work / "spotify_raw.json").read_text(encoding="utf-8"))
    albums = {r["id"]: r for r in tsv(os.path.join(HERE, "src", "albums.tsv"))}
    parts: dict[str, list[str]] = {}
    for p in tsv(os.path.join(HERE, "src", "parts.tsv")):
        parts.setdefault(p["album"], []).append(p["name_en"])
    rows: list[list[str]] = []
    sql = [
        """-- #111 사운드트랙 음반 41장에 Apple Music·Spotify 앨범 링크를 채운다(12/3 후속 ③).
-- 확실한 것만: 아티스트에 작곡가, 앨범 이름에 영화 이름, 편곡·커버·싱글 아님, 우리 음반 곡의 절반 이상(셋 이하면 전부)이 앨범 트랙에 있음.
-- 빈 칸만 채운다. 고른 근거는 seed_pipeline/curation/soundtrack-followups-2026-12-03/decisions.tsv.
"""
    ]
    for pid, r in raw.items():
        album = albums[pid]
        cid, film, ours = album["composer_id"], film_of(album["title_en"]), parts.get(pid, [])
        # Apple
        best_a: tuple[Any, ...] | None = None
        for aid, info in (r.get("apple") or {}).items():
            if not info:
                continue
            ok, hits, why = judge(
                cid, film, ours, info["name"] or "", info["artist"] or "", info["tracks"] or []
            )
            if ok:
                key = (aid not in r["mb_apple"], -hits, info.get("date") or "9999")
                if best_a is None or key < best_a[0]:
                    best_a = (key, aid, info, why)
        # Spotify
        best_s: tuple[Any, ...] | None = None
        for sid, info in ((sp.get(pid) or {}).get("albums") or {}).items():
            if not info or info.get("gone"):
                continue
            tracks = [t["name"] for t in info.get("tracks", [])]
            ok, hits, why = judge(
                cid, film, ours, info.get("name", ""), info.get("artists", ""), tracks
            )
            if ok:
                key = (sid not in r["mb_spotify"], -hits, "")
                if best_s is None or key < best_s[0]:
                    best_s = (key, sid, info, why)
        a_url = re.sub(r"\?.*$", "", best_a[2]["url"]) if best_a else ""
        s_url = f"https://open.spotify.com/album/{best_s[1]}" if best_s else ""
        rows.append(
            [
                pid,
                album["title"],
                film,
                str(len(ours)),
                a_url,
                best_a[2]["name"] if best_a else "",
                best_a[3] if best_a else "",
                "MB" if best_a and best_a[1] in r["mb_apple"] else ("검색" if best_a else ""),
                s_url,
                best_s[2].get("name", "") if best_s else "",
                best_s[3] if best_s else "",
                "MB" if best_s and best_s[1] in r["mb_spotify"] else ("검색" if best_s else ""),
                album["apple_music_url"],
                album["spotify_url"],
            ]
        )
        sets = []
        if a_url and album["apple_music_url"] == "NULL":
            sets.append(("apple_music_url", a_url))
        if s_url and album["spotify_url"] == "NULL":
            sets.append(("spotify_url", s_url))
        for column, url in sets:
            sql.append(
                f"-- {album['title']}: {url}\nUPDATE pieces piece SET piece.{column} = '{url}'\n"
                f"WHERE piece.id = {pid} AND piece.composer_id = {cid} AND piece.{column} IS NULL;\n"
            )
    with open(os.path.join(HERE, "decisions.tsv"), "w", encoding="utf-8") as handle:
        w = csv.writer(handle, delimiter="\t", lineterminator="\n")
        w.writerow(
            [
                "piece_id",
                "title",
                "film",
                "parts",
                "apple",
                "apple_album",
                "apple_why",
                "apple_from",
                "spotify",
                "spotify_album",
                "spotify_why",
                "spotify_from",
                "apple_before",
                "spotify_before",
            ]
        )
        w.writerows(rows)
    Path(sys.argv[2]).write_text("\n".join(sql), encoding="utf-8")
    print(
        "apple",
        sum(1 for x in rows if x[4]),
        "spotify",
        sum(1 for x in rows if x[8]),
        "of",
        len(rows),
    )


if __name__ == "__main__":
    main()
