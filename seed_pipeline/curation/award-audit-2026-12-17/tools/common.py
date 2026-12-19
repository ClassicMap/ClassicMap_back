"""감사 도구 공용: 수상 줄·연주자 문서·목록 문서 읽기, 이름 변형 만들기."""

import json
import os
import re
from typing import Any

from units import Unit, fold, split_units

HERE = os.path.dirname(os.path.abspath(__file__))
BASE = os.path.dirname(HERE)
RAW = os.path.join(BASE, "raw")


def load_awards() -> list[dict[str, Any]]:
    with open(os.path.join(BASE, "awards.jsonl"), encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def safe_name(title: str) -> str:
    return re.sub(r"[^\w\-.]+", "_", title, flags=re.UNICODE)[:150]


def load_page(lang: str, title: str) -> dict[str, Any] | None:
    path = os.path.join(RAW, "wiki", lang, safe_name(title) + ".json")
    if not os.path.exists(path):
        return None
    with open(path, encoding="utf-8") as f:
        page: dict[str, Any] = json.load(f)
        return page


def page_units(lang: str, title: str) -> list[Unit]:
    p = load_page(lang, title)
    if not p:
        return []
    return split_units(p["title"], p["url"], p["content"])


def sitelinks() -> dict[str, Any]:
    with open(os.path.join(RAW, "sitelinks.json"), encoding="utf-8") as f:
        links: dict[str, Any] = json.load(f)
        return links


# 이름이 짧거나 흔해서 성만으로는 못 찾는 경우의 추가 변형
EXTRA_NAMES: dict[str, list[str]] = {
    "Yo-Yo Ma": ["Yo-Yo Ma"],
    "Vladimir Samoylovych Horowitz": ["Vladimir Horowitz", "Horowitz"],
    "Artur Rubinstein": ["Arthur Rubinstein", "Artur Rubinstein"],
    "Berlin Philharmonic Orchestra": ["Berlin Philharmonic", "Berliner Philharmoniker"],
    "Vienna Philharmonic Orchestra": ["Vienna Philharmonic", "Wiener Philharmoniker"],
    "Royal Concertgebouw Orchestra": ["Concertgebouw"],
    "Bavarian Radio Symphony Orchestra": [
        "Bavarian Radio Symphony",
        "Symphonieorchester des Bayerischen Rundfunks",
    ],
    "Dresden Staatskapelle": ["Staatskapelle Dresden", "Dresden Staatskapelle"],
    "Metropolitan Opera Orchestra": ["Metropolitan Opera"],
    "Montreal Symphony Orchestra": ["Montreal Symphony", "Orchestre symphonique de Montréal"],
    "Philharmonia Orchestra": ["Philharmonia Orchestra"],
    "Orchestre de Paris": ["Orchestre de Paris"],
    "Mariinsky Theatre Orchestra": ["Mariinsky", "Kirov"],
    "Accademia Nazionale di Santa Cecilia": ["Santa Cecilia"],
    "Oslo Philharmonic": ["Oslo Philharmonic"],
    "Midori Goto": ["Midori"],
    "J J Jun Li Bui": ["Bui"],
}

SURNAME_STOP = {
    "Orchestra",
    "Philharmonic",
    "Symphony",
    "Kim",
    "Lee",
    "Li",
    "Lim",
    "Ma",
    "Chen",
    "Lu",
    "Yang",
    "Son",
    "Cho",
}


def name_variants(row: dict[str, Any], links: dict[str, Any]) -> list[str]:
    en = (row.get("artist_name_en") or "").strip()
    out: list[str] = []
    if en:
        out.append(en)
    out += EXTRA_NAMES.get(en, [])
    qid = row.get("wikidata")
    if qid and qid in links:
        t = links[qid].get("enwiki")
        if t:
            out.append(re.sub(r"\s*\(.*?\)$", "", t))
    parts = en.split()
    if (
        len(parts) >= 2
        and "Orchestra" not in en
        and "Philharmonic" not in en
        and "Symphony" not in en
    ):
        last = parts[-1]
        if last not in SURNAME_STOP and len(last) >= 4:
            out.append(last)
    seen: list[str] = []
    for v in out:
        if v and v not in seen:
            seen.append(v)
    return seen


def hits(units: list[Unit], names: list[str]) -> list[Unit]:
    """이름 변형이 들어 있는 단위. 여러 낱말 이름으로 먼저 찾고, 없을 때만 성 하나로 찾는다."""
    full = [n for n in names if " " in n or "-" in n]
    single = [n for n in names if n not in full]
    found = _hits(units, full) if full else []
    return found if found else _hits(units, single)


def _hits(units: list[Unit], names: list[str]) -> list[Unit]:
    keys = [fold(n) for n in names]
    res = []
    for u in units:
        t = fold(u.text)
        if any(re.search(r"(?<![a-z])" + re.escape(k) + r"(?![a-z])", t) for k in keys):
            res.append(u)
    return res
