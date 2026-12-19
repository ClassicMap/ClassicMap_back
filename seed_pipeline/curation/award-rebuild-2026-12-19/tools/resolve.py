"""문서 링크 대상 → 우리 연주자 id. 이름 비교 없이 위키데이터 사이트 링크와 넘겨주기만 쓴다."""

import glob
import json
import os
from typing import Any

from links import norm_title

# 넘겨주기 가운데 같은 대상의 다른 이름이 아니라 딸린 단체·이끈 사람으로 가는 것(손으로 확인).
# 이 제목으로 걸린 링크는 그 연주자로 잇지 않는다.
NOT_SAME = {
    ("en", "Cantus Cölln"),  # 앙상블 → 이끈 사람(콘라트 융헨넬)
    ("en", "Orchestra La Scintilla"),  # 시대 악기 앙상블 → 취리히 오페라 관현악단
    ("en", "Ambrosian Opera Chorus"),  # 다른 합창단 → 앰브로지안 싱어즈
    ("en", "Boston Symphony Chamber Players"),  # 실내악단 → 보스턴 심포니
    ("en", "Mark Volpe"),  # 사람 → 보스턴 심포니
    ("en", "BSO Classics"),  # 음반 레이블 → 보스턴 심포니
    ("de", "Bläserensemble Sabine Meyer"),  # 이끄는 관악 앙상블 → 자비네 마이어
}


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
                    if (lang, s) not in NOT_SAME:
                        idx.setdefault((lang, norm_title(s)), q)
    for path in glob.glob(os.path.join(root, "raw", "wd", "qids_*.json")):
        lang = os.path.basename(path)[len("qids_") : -len(".json")]
        with open(path, encoding="utf-8") as f:
            qm: dict[str, str] = json.load(f)
        for t, q in qm.items():
            if q in qid_artist:
                idx.setdefault((lang, norm_title(t)), q)
    return idx, qid_artist
