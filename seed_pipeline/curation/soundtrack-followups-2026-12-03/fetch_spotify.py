# ruff: noqa: E501 — 한국어 설명을 그대로 둔다.
"""사운드트랙 음반 41장의 Spotify 앨범 후보: 웹 플레이어 트랙 검색(「<작곡가 성> <영화>」) → 후보 앨범 임베드 페이지.

검색 세션은 앨범 링크 도구(`../piece-album-links-2026-11-08/spotify_search.py`)의 것을 그대로 쓴다(로그인 없는 헤드리스 브라우저가 잡은
웹 플레이어 요청, 토큰이 있으니 작업 폴더에만 두고 커밋하지 않는다). 후보는 작곡가 성이 트랙·앨범 아티스트나 앨범 이름에 있는 앨범.
출력: <작업 폴더>/spotify_raw.json {piece_id: {"term":…, "albums": {id: embed}}}
사용(seed_pipeline 에서, PLAYWRIGHT_MODULE 이 playwright-core 를 가리키게): uv run python curation/soundtrack-followups-2026-12-03/fetch_spotify.py <작업 폴더>
"""

import importlib.util
import json
import os
import sys
import time
from pathlib import Path
from typing import Any

HERE = os.path.dirname(os.path.abspath(__file__))
PICK_DIR = os.path.join(HERE, "..", "piece-album-links-2026-11-08")
LINKS_DIR = os.path.join(HERE, "..", "soundtrack-links-2026-11-11")


def load(name: str, folder: str) -> Any:
    sys.path.insert(0, folder)
    spec = importlib.util.spec_from_file_location(name, os.path.join(folder, name + ".py"))
    assert spec and spec.loader
    module: Any = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main() -> None:
    work = Path(sys.argv[1])
    raw = json.loads((work / "links_raw.json").read_text(encoding="utf-8"))
    out_path = work / "spotify_raw.json"
    out: dict[str, Any] = (
        json.loads(out_path.read_text(encoding="utf-8")) if out_path.exists() else {}
    )
    session = load("spotify_search", PICK_DIR).Session(str(work / "captured.json"))
    fetch_albums = load("fetch_albums", LINKS_DIR)
    surnames = {"93": "glass", "280": "nyman", "290": "kilar", "293": "muhly"}
    for pid, row in raw.items():
        if pid in out:
            continue
        term = row["term"]
        data = session.search(term)
        time.sleep(1.5)
        sur = surnames[row["composer_id"]]
        cands: list[str] = []
        for item in fetch_albums.spotify_tracks_of_search(data):
            mine = sur in item["artists"].lower() or sur in item["album"].lower()
            if mine and item["albumId"] not in cands:
                cands.append(item["albumId"])
        cands = list(dict.fromkeys(row["mb_spotify"] + cands))[:12]
        albums = {}
        for a in cands:
            albums[a] = fetch_albums.embed_album(a)
            time.sleep(0.8)
        out[pid] = {"term": term, "albums": albums}
        out_path.write_text(json.dumps(out, ensure_ascii=False, indent=1), encoding="utf-8")
        print(pid, term, len(cands), flush=True)
    print("done")


if __name__ == "__main__":
    main()
