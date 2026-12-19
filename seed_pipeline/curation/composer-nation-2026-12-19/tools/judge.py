# ruff: noqa: E501  (판정 인용·한국어 설명을 한 줄로 둔다)
"""연주자 14명의 대표 국적과 작곡가 두 번째 국적 판정표(사람이 읽고 정함)를 원문과 맞춰
decisions/ 로 쓴다. 인용(quote)은 evidence_*.jsonl 의 원문 글에 그대로 들어 있어야 한다(아니면 멈춘다).

연주자 대표 국적(2026-12-19 리드 지시):
- 위키데이터 P27(현대 국가) 과 위키백과 문서(en 또는 ko) 첫 문장·정보 상자가 같은 나라를 가리킬 때만
  그 나라를 대표(display_order 0)로 한다. 출생지(「Chinese-born」「~ 태생」「~ 출신」)는 나라로 치지 않는다.
- 지금 대표 나라가 두 근거(P27, 위키백과 문서) 어디에도 없으면 그 줄을 뺀다.
  한쪽에라도 있으면(첫 문장 꾸밈말·귀화 분류 등) 뒤로 보낸다.
- 근거가 갈리면(P27 과 문서가 다른 나라) 그대로 두고 보고한다.
- artists.nationality 칸도 #210·202612190012 와 같은 영어 국가명으로 맞춘다.

작곡가 두 번째 국적(2026-12-19 리드 지시, 연주자 202612190011 과 같은 규칙):
- add: P27 에 그 나라(현대 국가)가 있고, 위키백과 문서(en 또는 ko)가 국적·시민권·귀화로 적을 때.
  인정하는 글: 시민권·국적·귀화 문장, 정보 상자 국적·시민권 칸, 「…로 귀화한 사람」 분류.
- reject: 문서에 없거나, 첫 문장 꾸밈말·출생지뿐이거나, 문서가 그 국적이 없다고 적은 것.
사용: python3 -I tools/judge.py <폴더>
"""

import json
import os
import sys
from typing import Any

Quote = tuple[str, str]  # (언어, 원문 일부)

# 연주자 id → 판정. order 는 바꾼 뒤 나라 순서(대표 먼저), 나라마다 (근거 인용들, 까닭).
# drop 은 빼는 나라와 까닭. verdict: change | keep_split | already_ok
ARTISTS: dict[int, dict[str, Any]] = {
    191: {
        "verdict": "change",
        "value": "Germany",
        "order": [
            (
                "DE",
                [("ko", "한국계 독일의 바이올린 연주자")],
                "P27 독일, ko 첫 문장 「한국계 독일의」",
            ),
            (
                "KR",
                [("en", "is a South Korean and German classical violinist")],
                "P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로",
            ),
        ],
        "drop": [],
    },
    201: {
        "verdict": "change",
        "value": "United States",
        "order": [
            (
                "US",
                [("en", "citizenship = United States"), ("ko", "국적 = 미국")],
                "P27 미국, en 정보 상자 시민권·ko 정보 상자 국적 미국",
            ),
        ],
        "drop": [("CN", "P27 에 없고 문서는 「Chinese-born」(출생지)뿐")],
    },
    213: {
        "verdict": "change",
        "value": "Australia",
        "order": [
            (
                "AU",
                [("en", "is a Taiwanese-Australian violinist")],
                "P27 오스트레일리아, en 첫 문장 「Taiwanese-Australian」(ko 문서 없음)",
            ),
            (
                "TW",
                [("en", "is a Taiwanese-Australian violinist")],
                "P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로",
            ),
        ],
        "drop": [],
    },
    249: {
        "verdict": "change",
        "value": "Germany",
        "order": [
            (
                "DE",
                [("ko", "국적 = 독일")],
                "P27 독일, ko 정보 상자 국적·첫 문장 「러시아 출신 독일의」",
            ),
            (
                "RU",
                [("en", "is a Russian-German pianist")],
                "P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로",
            ),
        ],
        "drop": [],
    },
    270: {
        "verdict": "change",
        "value": "Germany",
        "order": [
            (
                "DE",
                [("en", "He holds Irish and German nationality")],
                "P27 독일·아일랜드, en 본문 국적 문장(첫 문장은 「South African-born」뿐). 두 나라 중 P27·지금 순서대로 독일을 앞에",
            ),
            (
                "IE",
                [("en", "He holds Irish and German nationality")],
                "P27 아일랜드, en 본문 국적 문장",
            ),
        ],
        "drop": [("GB", "P27·en 문서 어디에도 영국 국적 없음(ko 문서 없음)")],
    },
    284: {
        "verdict": "change",
        "value": "Belgium",
        "order": [
            (
                "BE",
                [("en", "is a Franco-Belgian cellist")],
                "P27 벨기에, en 첫 문장 「Franco-Belgian」(ko 문서 없음)",
            ),
            (
                "FR",
                [("en", "is a Franco-Belgian cellist")],
                "P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로",
            ),
        ],
        "drop": [],
    },
    291: {
        "verdict": "change",
        "value": "Austria",
        "order": [
            (
                "AT",
                [
                    ("en", "is a Russian-Austrian conductor"),
                    ("ko", "러시아-오스트리아 국적의 지휘자"),
                ],
                "P27 오스트리아, en·ko 첫 문장",
            ),
            (
                "RU",
                [("ko", "러시아-오스트리아 국적의 지휘자")],
                "P27 은 소련뿐(옛 국가)이고 en·ko 첫 문장에 있어 뒤로",
            ),
        ],
        "drop": [],
    },
    306: {
        "verdict": "keep_split",
        "why": "P27 은 스웨덴뿐, en 첫 문장은 「Israeli flautist」(ko 문서 없음). 근거가 갈려 그대로",
        "quotes": {"IL": [("en", "is an Israeli flautist")]},
    },
    367: {
        "verdict": "change",
        "value": "United States",
        "order": [
            (
                "US",
                [
                    ("ko", "국적 = 미국"),
                    ("en", "was a Russian and American pianist"),
                    ("en", "became an American citizen in 1944"),
                ],
                "P27 미국, ko 정보 상자 국적·en 첫 문장·본문 시민권",
            ),
        ],
        "drop": [
            (
                "UA",
                "P27 의 우크라이나는 deprecated, 문서는 「우크라이나 출신」(출생지)뿐",
            )
        ],
    },
    561: {
        "verdict": "keep_split",
        "why": "P27 은 독일뿐, en·ko 첫 문장은 「German-born Austrian」「독일 태생 오스트리아의」(독일은 출생지). 근거가 갈려 그대로",
        "quotes": {"AT": [("en", "was a German-born Austrian conductor")]},
    },
    567: {
        "verdict": "change",
        "value": "United States",
        "order": [
            (
                "US",
                [("ko", "국적 = 미국")],
                "P27 미국, ko 정보 상자 국적·첫 문장 「우크라이나 태생 미국의」",
            ),
            (
                "UA",
                [("en", "is a Ukrainian classical concert pianist")],
                "P27 에 없고 en 첫 문장에만 있어 뒤로",
            ),
        ],
        "drop": [],
    },
    585: {
        "verdict": "already_ok",
        "why": "12/19 저녁 위키데이터 P27 이 미국으로 바뀌어 지금 대표 국적(US)과 같음, en 첫 문장 「American conductor」",
        "quotes": {"US": [("en", "is an American conductor")]},
    },
    739: {
        "verdict": "change",
        "value": "United States",
        "order": [
            (
                "US",
                [
                    ("en", "was a Czech and American classical pianist"),
                    ("en", "eventually became a U.S. citizen"),
                ],
                "P27 미국(체코슬로바키아는 옛 국가), en 첫 문장·본문 시민권(ko 문서 없음)",
            ),
            (
                "CZ",
                [("en", "was a Czech and American classical pianist")],
                "P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로",
            ),
        ],
        "drop": [],
    },
    862: {
        "verdict": "change",
        "value": "United Kingdom",
        "order": [
            (
                "GB",
                [("en", "was a British conductor"), ("ko", "국적 = 영국")],
                "P27 영국, en 첫 문장·ko 정보 상자 국적",
            ),
            (
                "US",
                [("en", "Naturalized citizens of the United States")],
                "P27 에 없고 en 「미국으로 귀화한 사람」 분류에 있어 뒤로",
            ),
        ],
        "drop": [],
    },
}

# (작곡가 id, 나라 코드) → (판정, 근거 언어, 인용 일부, 까닭)
COMPOSERS: dict[tuple[int, str], tuple[str, str | None, str | None, str]] = {
    (28, "FR"): (
        "add",
        "en",
        "after receiving French citizenship in 1835",
        "en·ko 본문 시민권(1835)",
    ),
    (31, "AT"): ("reject", None, None, "문서에 오스트리아 국적 없음"),
    (31, "CH"): ("reject", None, None, "문서에 스위스 국적 없음(망명·거주뿐)"),
    (31, "IT"): ("reject", None, None, "문서에 이탈리아 국적 없음"),
    (40, "FR"): (
        "add",
        "en",
        "he took French nationality",
        "en 본문 국적(1872)·「프랑스로 귀화한 사람」 분류. P27 프랑스는 끝난 해가 죽은 해(1890)",
    ),
    (51, "US"): (
        "add",
        "en",
        "became naturalised American citizens",
        "en 본문 귀화(1943)",
    ),
    (57, "FR"): (
        "add",
        "en",
        "granted him French citizenship",
        "en 본문 시민권·ko 정보 상자 국적 프랑스",
    ),
    (72, "FR"): ("reject", None, None, "문서에 프랑스 국적 없음(파리에서 활동만)"),
    (81, "CH"): ("reject", None, None, "문서에 스위스 국적 없음(거주뿐)"),
    (81, "FR"): (
        "add",
        "en",
        "Stravinsky became a naturalized French citizen",
        "en 본문 귀화(1934)·ko 「프랑스로 귀화한 사람」 분류",
    ),
    (81, "US"): (
        "add",
        "en",
        "In 1945, Stravinsky received American citizenship",
        "en 본문 시민권(1945)·ko 「미국으로 귀화한 사람」 분류",
    ),
    (82, "DE"): (
        "reject",
        "en",
        "never sought German citizenship",
        "en 본문이 독일 시민권을 구하지 않았다고 적음",
    ),
    (82, "US"): (
        "add",
        "en",
        "In 1941, he became a U.S. citizen.",
        "en·ko 본문 시민권(1941)·ko 정보 상자 국적 「오스트리아, 미국」",
    ),
    (85, "US"): (
        "add",
        "en",
        "he became a US citizen in 1945 shortly before his death",
        "en 본문 시민권(1945, ko 정보 상자는 헝가리뿐)",
    ),
    (90, "DE"): ("add", "en", "In 1971, he obtained German citizenship", "en 본문 시민권(1971)"),
    (102, "DE"): ("reject", None, None, "문서에 독일 국적 없음(활동만)"),
    (102, "US"): (
        "add",
        "en",
        "Paik became a naturalized American citizen",
        "en 본문 귀화",
    ),
    (106, "US"): (
        "add",
        "en",
        "Hindemith became a U.S. citizen in 1946",
        "en 본문 시민권(1946)·ko 「미국으로 귀화한 사람」 분류",
    ),
    (499, "AT"): (
        "add",
        "en",
        "He became an Austrian citizen in 1968",
        "en 본문 시민권·ko 정보 상자 「헝가리 → 오스트리아」",
    ),
    (503, "US"): (
        "add",
        "en",
        "becoming a naturalized citizen in 1943",
        "en 본문 귀화(1943)",
    ),
}


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def find(hits: list[dict[str, Any]], q: Quote, key: object) -> dict[str, Any]:
    lang, quote = q
    found = [h for h in hits if h["lang"] == lang and quote in h["text"]]
    if not found:
        raise SystemExit(f"인용이 원문에 없음: {key} {quote!r}")
    return found[0]


def judge_artists(root: str) -> None:
    ev = {(x["id"], x["code"]): x for x in load(os.path.join(root, "evidence_artists.jsonl"))}
    rows = {r["id"]: r for r in load(os.path.join(root, "p27_artists.jsonl"))}
    if set(rows) != set(ARTISTS):
        raise SystemExit(f"연주자 판정이 맞지 않음 {sorted(set(rows) ^ set(ARTISTS))}")
    out = []
    for aid in sorted(ARTISTS):
        d = ARTISTS[aid]
        r = rows[aid]
        current = [n["code"] for n in r["nationalities"]]
        rec: dict[str, Any] = {
            "id": aid,
            "name": r["name"],
            "nationality": r["nationality"],
            "current": current,
            "p27": r["usable"],
            "verdict": d["verdict"],
        }
        if d["verdict"] == "change":
            target = []
            for code, quotes, why in d["order"]:
                cites = [find(ev[(aid, code)]["hits"], q, (aid, code)) for q in quotes]
                target.append(
                    {
                        "code": code,
                        "in_p27": code in r["usable"],
                        "why": why,
                        "evidence": [
                            {"url": c["url"], "kind": c["kind"], "text": c["text"]} for c in cites
                        ],
                    }
                )
            if not target[0]["in_p27"]:
                raise SystemExit(f"대표 국적이 P27 에 없음: {aid}")
            dropped = [{"code": c, "why": w} for c, w in d["drop"]]
            if sorted([t["code"] for t in target] + [x["code"] for x in dropped]) != sorted(
                set(current) | {t["code"] for t in target}
            ):
                raise SystemExit(f"나라가 빠지거나 남음: {aid}")
            rec.update({"value": d["value"], "target": target, "drop": dropped})
        else:
            rec["why"] = d["why"]
            rec["evidence"] = [
                {"code": code, "url": c["url"], "kind": c["kind"], "text": c["text"]}
                for code, quotes in d["quotes"].items()
                for c in [find(ev[(aid, code)]["hits"], q, (aid, code)) for q in quotes]
            ]
        out.append(rec)
    with open(os.path.join(root, "decisions", "artist_primary.jsonl"), "w", encoding="utf-8") as f:
        for x in out:
            f.write(json.dumps(x, ensure_ascii=False, sort_keys=True) + "\n")
    for v in ("change", "keep_split", "already_ok"):
        print("artist", v, sum(x["verdict"] == v for x in out))


def judge_composers(root: str) -> None:
    ev = {(x["id"], x["code"]): x for x in load(os.path.join(root, "evidence_composers.jsonl"))}
    if set(ev) != set(COMPOSERS):
        raise SystemExit(
            f"판정 빠짐 {sorted(set(ev) - set(COMPOSERS))}, 남음 {sorted(set(COMPOSERS) - set(ev))}"
        )
    with open(os.path.join(root, "nationality_map.json"), encoding="utf-8") as f:
        nmap = json.load(f)
    out = []
    for key in sorted(COMPOSERS):
        verdict, lang, quote, why = COMPOSERS[key]
        x = ev[key]
        url = None
        text = None
        if quote is not None and lang is not None:
            hit = find(x["hits"], (lang, quote), key)
            url, text = hit["url"], hit["text"]
        if verdict == "add" and url is None:
            raise SystemExit(f"넣는 줄에 근거가 없음: {key}")
        out.append(
            {
                "id": key[0],
                "name": x["name"],
                "english_name": x["english_name"],
                "nationality": x["nationality"],
                "legacy_code": x["legacy_code"],
                "code": key[1],
                "slash_rest": nmap["slash_rest"].get(x["nationality"]) == key[1],
                "verdict": verdict,
                "why": why,
                "evidence_url": url,
                "quote": quote,
                "source_text": text,
            }
        )
    with open(
        os.path.join(root, "decisions", "composer_second_nationality.jsonl"), "w", encoding="utf-8"
    ) as f:
        for r in out:
            f.write(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n")
    for v in ("add", "reject"):
        rows = [r for r in out if r["verdict"] == v]
        print("composer", v, len(rows), "people", len({r["id"] for r in rows}))


def main() -> None:
    root = sys.argv[1]
    judge_artists(root)
    judge_composers(root)


if __name__ == "__main__":
    main()
