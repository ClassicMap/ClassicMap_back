"""위키백과 문서(en·ko)에서 나라마다 국적·시민권·귀화 문장, 정보 상자 칸, 첫 문장을 뽑는다.

award-nation-2026-12-19/tools/evidence.py 와 같은 방식이다. 판정은 사람이 decisions/ 에 적는다.
- 문장: 국적 낱말(citizen·citizenship·naturalis/zed·nationality·passport·국적·시민권·귀화)과
  그 나라 이름·형용사가 함께 있는 문장.
- 정보 상자: nationality·citizenship 칸.
- 첫 문장(lead): 연주자 대표 국적 판정에 쓴다(리드 지시: P27 과 첫 문장·정보 상자가 같은 나라).
  두 번째 국적은 첫 문장만으로는 넣지 않는다.
사용: python3 -I tools/evidence.py <폴더>
  → evidence_artists.jsonl(14명, P27·지금 국적의 나라마다),
    evidence_composers.jsonl(두 번째 국적 후보)
"""

import json
import os
import re
import sys
from typing import Any

NAMES: dict[str, list[str]] = {
    "AT": ["Austria", "Austrian", "오스트리아"],
    "AU": ["Australia", "Australian", "호주", "오스트레일리아"],
    "BE": ["Belgium", "Belgian", "벨기에"],
    "CH": ["Switzerland", "Swiss", "스위스"],
    "CN": ["China", "Chinese", "중국"],
    "CZ": ["Czech", "Czechia", "Czechoslovak", "체코"],
    "DE": ["Germany", "German", "독일"],
    "FR": ["France", "French", "프랑스"],
    "GB": ["United Kingdom", "British", "Britain", "UK", "U.K.", "English", "영국"],
    "HU": ["Hungary", "Hungarian", "헝가리"],
    "IE": ["Ireland", "Irish", "아일랜드"],
    "IL": ["Israel", "Israeli", "이스라엘"],
    "IT": ["Italy", "Italian", "이탈리아"],
    "KR": ["Korea", "Korean", "한국", "대한민국"],
    "PL": ["Poland", "Polish", "폴란드"],
    "RU": ["Russia", "Russian", "러시아"],
    "SE": ["Sweden", "Swedish", "스웨덴"],
    "TW": ["Taiwan", "Taiwanese", "대만", "타이완"],
    "UA": ["Ukraine", "Ukrainian", "우크라이나"],
    "US": ["United States", "American", "U.S.", "US", "USA", "미국"],
}
KEY = re.compile(r"citizen|naturali[sz]|nationality|passport|국적|시민권|귀화", re.I)
INFOBOX = re.compile(r"^\s*\|\s*(nationality|citizenship|국적|시민권)\s*=\s*(.+)$", re.I | re.M)
CATEGORY = re.compile(r"\[\[(?:Category|분류):([^\]|]+)", re.I)


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def plain(t: str) -> str:
    t = re.sub(r"<ref[^>]*/>", "", t)
    t = re.sub(r"<ref[^>]*>.*?</ref>", "", t, flags=re.S)
    t = re.sub(r"<!--.*?-->", "", t, flags=re.S)
    for _ in range(3):
        t = re.sub(r"\{\{[^{}]*\}\}", "", t)
    t = re.sub(r"\[\[(?:[^|\]]*\|)?([^\]]*)\]\]", r"\1", t)
    t = re.sub(r"'{2,}", "", t)
    return t


ABBR = ("U.S.", "U.K.")


def sentences(t: str) -> list[str]:
    # 「became a U.S. citizen」이 약어 점에서 잘리지 않게 약어를 잠시 바꿔 둔다
    for i, a in enumerate(ABBR):
        t = t.replace(a, f"\x00{i}\x00")
    parts = [s.strip() for s in re.split(r"(?<=[.!?。])\s+|\n+", t) if s.strip()]
    out = []
    for s in parts:
        for i, a in enumerate(ABBR):
            s = s.replace(f"\x00{i}\x00", a)
        out.append(s)
    return out


def mentions(s: str, code: str) -> bool:
    return any(re.search(r"(?<![A-Za-z])" + re.escape(n) + r"(?![a-z])", s) for n in NAMES[code])


def lead(t: str) -> str | None:
    for s in sentences(plain(t)):
        if re.search(r"\bis an?\b|\bwas an?\b|(은|는) .*(이다|입니다)", s) and not s.startswith(
            ("|", "{", "[", "=", "*", "#")
        ):
            return s[:400]
    return None


def hits_for(
    pages: dict[str, dict[str, Any]], titles: dict[str, str | None], code: str
) -> list[dict[str, Any]]:
    hits: list[dict[str, Any]] = []
    for lang in ("en", "ko"):
        p = pages[lang].get(titles[lang] or "")
        if not p:
            continue
        for m in INFOBOX.finditer(p["content"]):
            val = plain(m.group(2))
            hits.append(
                {
                    "lang": lang,
                    "url": p["url"],
                    "kind": "infobox",
                    "text": f"{m.group(1)} = {val.strip()}",
                    "match": mentions(val, code),
                }
            )
        for s in sentences(plain(p["content"])):
            if KEY.search(s) and mentions(s, code):
                hits.append(
                    {
                        "lang": lang,
                        "url": p["url"],
                        "kind": "sentence",
                        "text": s[:500],
                        "match": True,
                    }
                )
        for cat in CATEGORY.findall(p["content"]):
            if re.search(r"naturali[sz]ed|귀화", cat, re.I) and mentions(cat, code):
                hits.append(
                    {"lang": lang, "url": p["url"], "kind": "category", "text": cat, "match": True}
                )
        ld = lead(p["content"])
        if ld:
            hits.append(
                {
                    "lang": lang,
                    "url": p["url"],
                    "kind": "lead",
                    "text": ld,
                    "match": mentions(ld, code),
                }
            )
    return hits


def main() -> None:
    root = sys.argv[1]
    pages: dict[str, dict[str, Any]] = {}
    for lang in ("en", "ko"):
        with open(os.path.join(root, "raw", "wiki", f"{lang}.json"), encoding="utf-8") as f:
            pages[lang] = json.load(f)

    out = []
    for r in load(os.path.join(root, "p27_artists.jsonl")):
        titles = {"en": r["enwiki"], "ko": r["kowiki"]}
        codes = sorted(set(r["usable"]) | {n["code"] for n in r["nationalities"]})
        for code in codes:
            out.append(
                {
                    "id": r["id"],
                    "name": r["name"],
                    "nationality": r["nationality"],
                    "code": code,
                    "in_p27": code in r["usable"],
                    "hits": hits_for(pages, titles, code),
                }
            )
    with open(os.path.join(root, "evidence_artists.jsonl"), "w", encoding="utf-8") as f:
        for x in out:
            f.write(json.dumps(x, ensure_ascii=False, sort_keys=True) + "\n")
    print("artist pairs", len(out))

    out = []
    for r in load(os.path.join(root, "p27_composers.jsonl")):
        titles = {"en": r["enwiki"], "ko": r["kowiki"]}
        for code in r["extra"]:
            out.append(
                {
                    "id": r["id"],
                    "name": r["name"],
                    "english_name": r["english_name"],
                    "nationality": r["nationality"],
                    "legacy_code": r["legacy_code"],
                    "code": code,
                    "hits": hits_for(pages, titles, code),
                }
            )
    with open(os.path.join(root, "evidence_composers.jsonl"), "w", encoding="utf-8") as f:
        for x in out:
            f.write(json.dumps(x, ensure_ascii=False, sort_keys=True) + "\n")
    print(
        "composer pairs",
        len(out),
        "with sentence/infobox/category match",
        sum(any(h["match"] and h["kind"] != "lead" for h in x["hits"]) for x in out),
    )


if __name__ == "__main__":
    main()
