# ruff: noqa: E501 — 한국어 설명을 그대로 둔다.
"""12/3 사운드트랙 음반(#111) 41장의 Apple Music·Spotify 앨범 후보를 모은다.

1. MusicBrainz: 음반 묶음을 만든 release group 의 모든 release 링크(url-rels)에서 Apple·Spotify 앨범 id.
2. iTunes Lookup(id → 앨범 이름·아티스트·트랙)으로 Apple id 가 살아 있는지와 내용을 확인한다.
3. Spotify 임베드 페이지(open.spotify.com/embed/album/<id>)로 앨범 이름·아티스트·트랙을 확인한다.
4. MB 에 링크가 없는 음반은 iTunes Search(작곡가 성 + 영화 이름, 앨범)로 후보를 더 모은다.

출력: <작업 폴더>/links_raw.json {piece_id: {"rgs": [...], "apple": {id: lookup}, "spotify": {id: embed}, "apple_search": [...]}}
사용(seed_pipeline 에서): uv run python curation/soundtrack-followups-2026-12-03/fetch_links.py <작업 폴더>
"""

import csv
import json
import os
import re
import sys
import time
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Any

HERE = os.path.dirname(os.path.abspath(__file__))
PREV = os.path.join(HERE, "..", "soundtrack-albums-2026-12-03")
sys.path.insert(0, os.path.join(HERE, "..", "catalog-wave6-2026-11-10", "tools"))
import film_catalog as fc  # type: ignore[import-not-found]  # noqa: E402
from fetch import mb  # type: ignore[import-not-found]  # noqa: E402

APPLE = re.compile(
    r"https?://(?:music|itunes)\.apple\.com/(?:[a-z]{2}/)?album/(?:[^/?\s]*/)?(?:id)?(\d{6,})"
)
SPOTIFY = re.compile(r"https?://open\.spotify\.com/album/([A-Za-z0-9]{22})")
UA = "ClassicMapResearch/1.0"
SURNAME = {"93": "Glass", "280": "Nyman", "290": "Kilar", "293": "Muhly"}


def get(url: str, cache: Path, delay: float) -> str:
    key = re.sub(r"[^A-Za-z0-9]+", "_", url)[-150:]
    path = cache / key
    if path.exists():
        return path.read_text(encoding="utf-8")
    for attempt in range(5):
        time.sleep(delay)
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA})
            with urllib.request.urlopen(req, timeout=40) as response:
                body = str(response.read().decode("utf-8"))
            path.write_text(body, encoding="utf-8")
            return body
        except Exception as error:
            if attempt == 4:
                print("fail", url, error, file=sys.stderr)
                return ""
            time.sleep(5 * (attempt + 1))
    return ""


def album_rgs() -> dict[str, list[str]]:
    """음반 작품 id → release group 목록(#111 의 groups.json·albums.tsv·result 로)."""
    plan = json.loads(Path(PREV, "groups.json").read_text(encoding="utf-8"))
    rows = [
        r
        for r in csv.DictReader(
            Path(PREV, "albums.tsv").read_text(encoding="utf-8").splitlines(), delimiter="\t"
        )
        if not r["key"].startswith("#")
    ]
    albums = {
        r["id"]: r
        for r in csv.DictReader(
            Path(HERE, "src", "albums.tsv").read_text(encoding="utf-8").splitlines(),
            delimiter="\t",
            quoting=csv.QUOTE_NONE,
        )
    }
    out: dict[str, list[str]] = {}
    for r in rows:
        g = plan["groups"][r["key"]]
        if r["action"] == "existing":
            pid = r["container"]
        elif r["action"] == "new":
            pid = next(
                a
                for a, row in albums.items()
                if row["composer_id"] == g["cid"] and row["title"] == r["title_ko"]
            )
        else:
            continue
        out.setdefault(pid, [])
        out[pid] += [x for x in g["rgs"] if x not in out[pid]]
    return out


def embed(album_id: str, cache: Path) -> dict[str, Any] | None:
    body = get(f"https://open.spotify.com/embed/album/{album_id}", cache, 1.0)
    m = re.search(r'<script id="__NEXT_DATA__" type="application/json">(.*?)</script>', body, re.S)
    if not m:
        return None
    data = json.loads(m.group(1))
    entity = (
        data.get("props", {})
        .get("pageProps", {})
        .get("state", {})
        .get("data", {})
        .get("entity", {})
    )
    if not entity:
        return None
    return {
        "name": entity.get("name"),
        "artists": [a.get("name") for a in entity.get("artists", []) or []]
        or [entity.get("subtitle")],
        "tracks": [t.get("title") for t in entity.get("trackList", []) or []],
        "release": entity.get("releaseDate"),
    }


def lookup(ids: list[str], cache: Path) -> dict[str, Any]:
    out: dict[str, Any] = {}
    for i in ids:
        body = get(f"https://itunes.apple.com/lookup?id={i}&entity=song&limit=200", cache, 3.3)
        res = json.loads(body).get("results", []) if body else []
        coll = [r for r in res if r.get("wrapperType") == "collection"]
        if not coll:
            out[i] = None
            continue
        c = coll[0]
        out[i] = {
            "name": c.get("collectionName"),
            "artist": c.get("artistName"),
            "url": c.get("collectionViewUrl"),
            "count": c.get("trackCount"),
            "date": c.get("releaseDate"),
            "tracks": [r.get("trackName") for r in res if r.get("wrapperType") == "track"],
        }
    return out


def main() -> None:
    work = Path(sys.argv[1])
    cache = work / "http"
    cache.mkdir(parents=True, exist_ok=True)
    albums = {
        r["id"]: r
        for r in csv.DictReader(
            Path(HERE, "src", "albums.tsv").read_text(encoding="utf-8").splitlines(),
            delimiter="\t",
            quoting=csv.QUOTE_NONE,
        )
    }
    out: dict[str, Any] = {}
    for pid, rgs in album_rgs().items():
        row = albums[pid]
        apple: list[str] = []
        spotify: list[str] = []
        titles: list[str] = []
        for rg in rgs:
            page = mb("release", {"release-group": rg, "inc": "url-rels", "limit": 100}) or {}
            for release in page.get("releases", []):
                titles.append(release.get("title") or "")
                for rel in release.get("relations", []):
                    url = (rel.get("url") or {}).get("resource", "")
                    a = APPLE.search(url)
                    if a and a.group(1) not in apple:
                        apple.append(a.group(1))
                    s = SPOTIFY.search(url)
                    if s and s.group(1) not in spotify:
                        spotify.append(s.group(1))
        film = re.sub(r"\s*\((?:Original )?Soundtrack\)$", "", fc.film_title(row["title_en"]))
        term = f"{SURNAME[row['composer_id']]} {film}"
        search_ids: list[str] = []
        for t in (term, f"{film} soundtrack"):
            body = get(
                "https://itunes.apple.com/search?"
                + urllib.parse.urlencode(
                    {"term": t, "entity": "album", "limit": 25, "country": "us"}
                ),
                cache,
                3.3,
            )
            for r in json.loads(body).get("results", []) if body else []:
                if str(r["collectionId"]) not in search_ids:
                    search_ids.append(str(r["collectionId"]))
        out[pid] = {
            "title": row["title"],
            "title_en": row["title_en"],
            "composer_id": row["composer_id"],
            "rgs": rgs,
            "film": film,
            "term": term,
            "mb_apple": apple,
            "mb_spotify": spotify,
            "apple": lookup(apple + [i for i in search_ids if i not in apple], cache),
            "apple_search": search_ids,
            "spotify": {i: embed(i, cache) for i in spotify},
        }
        print(
            pid,
            row["title"],
            "mb apple",
            len(apple),
            "mb spotify",
            len(spotify),
            "search",
            len(search_ids),
            flush=True,
        )
    (work / "links_raw.json").write_text(
        json.dumps(out, ensure_ascii=False, indent=1), encoding="utf-8"
    )


if __name__ == "__main__":
    main()
