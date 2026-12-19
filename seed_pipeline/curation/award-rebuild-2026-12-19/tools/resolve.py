"""문서 링크 대상 → 우리 연주자 id. 이름 비교 없이 위키데이터 사이트 링크와 넘겨주기만 쓴다."""

import glob
import json
import os
from typing import Any

from links import norm_title


def load_jsonl(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def title_index(root: str) -> tuple[dict[tuple[str, str], str], dict[str, int]]:
    """(언어, 제목) → QID, QID → artist_id. 숨긴 연주자는 뺀다."""
    qid_artist: dict[str, int] = {}
    for a in load_jsonl(os.path.join(root, "artists.jsonl")):
        if a["hidden_reason"]:
            continue
        for q in a["wikidata"] or []:
            qid_artist[q] = int(a["id"])
    with open(os.path.join(root, "raw", "wd", "artists.json"), encoding="utf-8") as f:
        ents: dict[str, Any] = json.load(f)
    idx: dict[tuple[str, str], str] = {}
    page_qid: dict[tuple[str, str], str] = {}
    for q, e in ents.items():
        if q not in qid_artist:
            continue
        for site, sl in e.get("sitelinks", {}).items():
            lang = site.removesuffix("wiki")
            idx[(lang, norm_title(sl["title"]))] = q
            page_qid[(lang, sl["title"])] = q
    for path in glob.glob(os.path.join(root, "raw", "wd", "redirects_*.json")):
        lang = os.path.basename(path)[len("redirects_") : -len(".json")]
        with open(path, encoding="utf-8") as f:
            rd: dict[str, list[str]] = json.load(f)
        for target, sources in rd.items():
            q = page_qid.get((lang, target))
            if q:
                for s in sources:
                    idx.setdefault((lang, norm_title(s)), q)
    for path in glob.glob(os.path.join(root, "raw", "wd", "qids_*.json")):
        lang = os.path.basename(path)[len("qids_") : -len(".json")]
        with open(path, encoding="utf-8") as f:
            qm: dict[str, str] = json.load(f)
        for t, q in qm.items():
            if q in qid_artist:
                idx.setdefault((lang, norm_title(t)), q)
    return idx, qid_artist
