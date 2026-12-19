"""두 번째 국적 후보마다 위키백과 문서(en·ko)에서 국적·시민권·귀화 문장과 정보 상자 칸을 뽑는다.

판정은 사람이 decisions/second_nationality.jsonl 에 적는다. 이 도구는 읽을 거리만 모은다.
- 문장: 국적 낱말(citizen·citizenship·naturalis/zed·nationality·passport·국적·시민권·귀화)과
  그 나라 이름·형용사가 함께 있는 문장.
- 정보 상자: nationality·citizenship 칸.
- 첫 문장(lead): 참고로만 싣는다(「Georgian-French pianist」 꼴). 이것만으로는 넣지 않는다.
사용: python3 -I tools/evidence.py <폴더>  → evidence.jsonl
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
    "CA": ["Canada", "Canadian", "캐나다"],
    "CH": ["Switzerland", "Swiss", "스위스"],
    "DE": ["Germany", "German", "독일"],
    "ES": ["Spain", "Spanish", "스페인"],
    "FR": ["France", "French", "프랑스"],
    "GB": ["United Kingdom", "British", "Britain", "UK", "U.K.", "English", "영국"],
    "HU": ["Hungary", "Hungarian", "헝가리"],
    "IE": ["Ireland", "Irish", "아일랜드"],
    "IL": ["Israel", "Israeli", "이스라엘"],
    "IR": ["Iran", "Iranian", "이란"],
    "IT": ["Italy", "Italian", "이탈리아"],
    "JP": ["Japan", "Japanese", "일본"],
    "PL": ["Poland", "Polish", "폴란드"],
    "PS": ["Palestine", "Palestinian", "팔레스타인"],
    "RU": ["Russia", "Russian", "러시아"],
    "SE": ["Sweden", "Swedish", "스웨덴"],
    "UA": ["Ukraine", "Ukrainian", "우크라이나"],
    "US": ["United States", "American", "U.S.", "USA", "미국"],
    "VE": ["Venezuela", "Venezuelan", "베네수엘라"],
}
KEY = re.compile(r"citizen|naturali[sz]|nationality|passport|국적|시민권|귀화", re.I)
INFOBOX = re.compile(r"^\s*\|\s*(nationality|citizenship|국적|시민권)\s*=\s*(.+)$", re.I | re.M)


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def plain(t: str) -> str:
    t = re.sub(r"<ref[^>]*/>", "", t)
    t = re.sub(r"<ref[^>]*>.*?</ref>", "", t, flags=re.S)
    t = re.sub(r"\{\{[^{}]*\}\}", "", t)
    t = re.sub(r"\[\[(?:[^|\]]*\|)?([^\]]*)\]\]", r"\1", t)
    t = re.sub(r"'{2,}", "", t)
    return t


def sentences(t: str) -> list[str]:
    return [s.strip() for s in re.split(r"(?<=[.!?。])\s+|\n+", t) if s.strip()]


def mentions(s: str, code: str) -> bool:
    return any(re.search(r"(?<![A-Za-z])" + re.escape(n) + r"(?![a-z])", s) for n in NAMES[code])


def lead(t: str) -> str | None:
    for s in sentences(plain(t)):
        if re.search(r"\bis an?\b|\bwas an?\b|(은|는) .*(이다|입니다)", s) and not s.startswith(
            ("|", "{", "[", "=")
        ):
            return s[:400]
    return None


def main() -> None:
    root = sys.argv[1]
    pages: dict[str, dict[str, Any]] = {}
    for lang in ("en", "ko"):
        with open(os.path.join(root, "raw", "wiki", f"{lang}.json"), encoding="utf-8") as f:
            pages[lang] = json.load(f)
    out = []
    for r in load(os.path.join(root, "p27.jsonl")):
        if not r["extra"]:
            continue
        for code in r["extra"]:
            hits = []
            for lang, title in (("en", r["enwiki"]), ("ko", r["kowiki"])):
                p = pages[lang].get(title or "")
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
            out.append(
                {
                    "id": r["id"],
                    "name": r["name"],
                    "english_name": r["english_name"],
                    "nationality": r["nationality"],
                    "legacy_code": r["legacy_code"],
                    "code": code,
                    "hits": hits,
                }
            )
    with open(os.path.join(root, "evidence.jsonl"), "w", encoding="utf-8") as f:
        for x in out:
            f.write(json.dumps(x, ensure_ascii=False, sort_keys=True) + "\n")
    print(
        "pairs",
        len(out),
        "with sentence/infobox match",
        sum(any(h["match"] and h["kind"] != "lead" for h in x["hits"]) for x in out),
    )


if __name__ == "__main__":
    main()
