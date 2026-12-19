"""두 번째 국적 판정표(사람이 읽고 정함)를 evidence.jsonl 의 원문과 맞춰
decisions/second_nationality.jsonl 로 쓴다.

규칙(2026-12-19 리드 지시):
- 넣기(add): 위키데이터 P27 에 그 나라(현대 국가)가 있고, 위키백과 문서(en 또는 ko)가
  국적·시민권·귀화로 적고 있을 때. 인정하는 글: 시민권·국적·귀화 문장, 정보 상자 국적·시민권 칸,
  「…로 귀화한 사람」 분류.
- 후보(candidate): 첫 문장의 「Taiwanese-Australian」 같은 꾸밈말뿐이거나,
  문서끼리 어긋나 애매한 것.
- 넣지 않음(reject): 문서에 없거나 출생지·「~계」뿐이거나, 문서가 그 국적을 버렸다·없다고 적은 것.
- 대표 국적(primary): 지금 값이 International 이라 대표 국적이 없는 연주자. 202612190005(#210)의
  소리타·가르시아처럼 P27 과 위키백과 문서(첫 문장 포함)가 같은 나라일 때 nationality 칸을 그 나라로
  고치고 display_order 0 줄을 넣는다(2026-12-19 리드 결정, 202612190012).
인용(quote)은 evidence.jsonl 의 원문 글에 그대로 들어 있어야 한다(아니면 멈춘다).
사용: python3 -I tools/judge.py <폴더>
"""

import json
import os
import sys
from typing import Any

# (연주자 id, 나라 코드) → (판정, 근거 언어, 인용 일부, 까닭)
D: dict[tuple[int, str], tuple[str, str | None, str | None, str]] = {
    (191, "DE"): (
        "candidate",
        "en",
        "is a South Korean and German classical violinist",
        "첫 문장 꾸밈말뿐, ko 는 「한국계 독일의」",
    ),
    (201, "US"): (
        "add",
        "en",
        "citizenship = United States",
        "en 정보 상자 시민권, ko 정보 상자 국적 미국",
    ),
    (203, "IL"): ("add", "ko", "국적 = 이스라엘, 미국", "ko 정보 상자 국적"),
    (203, "RU"): ("reject", None, None, "문서에 러시아 국적 없음(소련 태생)"),
    (204, "CH"): ("add", "en", "holds citizenship for Switzerland and Argentina", "en 본문 시민권"),
    (205, "ES"): ("add", "en", "he was granted Spanish nationality", "en 본문 국적 취득(2022)"),
    (206, "GB"): (
        "add",
        "en",
        "He became a British citizen in 2002",
        "en 본문 시민권, ko 「러시아, 영국, 이스라엘 국적」",
    ),
    (206, "IL"): (
        "add",
        "en",
        "an Israeli citizen in 2013",
        "en 본문 시민권, ko 「러시아, 영국, 이스라엘 국적」",
    ),
    (208, "AT"): (
        "reject",
        "en",
        "gave up his Austrian citizenship",
        "en 본문: 오스트리아 시민권을 버리고 영국 시민권을 받음",
    ),
    (208, "HU"): (
        "candidate",
        "ko",
        "국적 = 헝가리, 오스트리아, 영국",
        "ko 정보 상자뿐이고 같은 칸의 오스트리아는 en 이 버렸다고 적음(솔티 664 와 같게 후보)",
    ),
    (213, "AU"): (
        "candidate",
        "en",
        "is a Taiwanese-Australian violinist",
        "첫 문장 꾸밈말뿐, ko 문서 없음",
    ),
    (214, "DE"): ("reject", None, None, "문서에 독일 국적 없음"),
    (215, "US"): (
        "candidate",
        "ko",
        "국적 = 중국계 미국인",
        "ko 정보 상자 국적이 「중국계 미국인」, en 은 첫 문장 「American cellist」뿐",
    ),
    (216, "IL"): (
        "add",
        "en",
        "where he holds citizenship",
        "en 본문 시민권, ko 「이스라엘로 이민 후 거기서 시민권을 얻었다」",
    ),
    (228, "CA"): (
        "primary",
        "en",
        "is a Canadian pianist",
        "지금 값 International. P27 캐나다와 en 첫 문장이 같아 대표 국적으로(#210 규칙)",
    ),
    (232, "IT"): (
        "primary",
        "en",
        "is an Italian pianist",
        "지금 값 International. P27 이탈리아와 en 첫 문장이 같아 대표 국적으로(#210 규칙)",
    ),
    (233, "CA"): ("reject", None, None, "지금 값 International. en·ko 문서 없어 보류"),
    (244, "JP"): (
        "reject",
        "ko",
        "대한민국의 바이올리니스트",
        "en 문서 없음, ko 문서는 대한민국만 적음",
    ),
    (249, "DE"): ("add", "ko", "국적 = 독일", "ko 정보 상자 국적(en 첫 문장 Russian-German)"),
    (252, "GB"): (
        "add",
        "en",
        "Category:Naturalised citizens of the United Kingdom",
        "en·ko 「영국으로 귀화한 사람」 분류",
    ),
    (257, "PL"): ("reject", "ko", "캐나다의 폴란드계 피아노 연주자", "「폴란드계」뿐"),
    (261, "AU"): (
        "add",
        "en",
        "his assumption of Australian citizenship",
        "en 본문 시민권, ko 「2005년에 호주 시민이 되었기 때문에 이중 국적」",
    ),
    (266, "US"): (
        "candidate",
        "en",
        "is a Japanese-born American violinist",
        "첫 문장 꾸밈말뿐, ko 문서 없음",
    ),
    (267, "IL"): (
        "candidate",
        "en",
        "is an Israeli-American violinist",
        "en 첫 문장 꾸밈말, ko 정보 상자는 「이스라엘계 미국인」",
    ),
    (270, "DE"): ("add", "en", "He holds Irish and German nationality", "en 본문 국적"),
    (270, "IE"): ("add", "en", "He holds Irish and German nationality", "en 본문 국적"),
    (276, "CH"): ("reject", None, None, "문서에 스위스 국적 없음(Argentina-born)"),
    (284, "BE"): (
        "candidate",
        "en",
        "is a Franco-Belgian cellist",
        "첫 문장 꾸밈말뿐, ko 문서 없음",
    ),
    (288, "RU"): (
        "add",
        "en",
        "He held both Latvian and Russian citizenship",
        "en 본문·정보 상자 시민권",
    ),
    (291, "AT"): (
        "add",
        "ko",
        "러시아-오스트리아 국적의 지휘자",
        "ko 본문 국적(en 첫 문장 Russian-Austrian)",
    ),
    (291, "DE"): ("reject", None, None, "문서에 독일 국적 없음"),
    (300, "AT"): (
        "add",
        "en",
        "Kaufmann has German and Austrian dual citizenship",
        "en 본문 이중 시민권(2021)",
    ),
    (302, "AT"): ("reject", None, None, "문서에 오스트리아 국적 없음"),
    (306, "SE"): ("reject", None, None, "문서에 스웨덴 국적 없음"),
    (367, "US"): (
        "add",
        "en",
        "became an American citizen in 1944",
        "en 본문 시민권, ko 정보 상자 국적 미국·「미국으로 귀화한 사람」 분류",
    ),
    (368, "FR"): ("reject", None, None, "문서에 프랑스 국적 없음"),
    (368, "US"): (
        "add",
        "ko",
        "1946년 미국에 귀화했고",
        "ko 본문 귀화·정보 상자 국적 「폴란드, 미국」",
    ),
    (370, "CH"): ("reject", None, None, "문서에 스위스 국적 없음"),
    (561, "DE"): ("reject", "en", "German-born Austrian conductor", "출생지(German-born)뿐"),
    (564, "FR"): (
        "add",
        "ko",
        "국적 = 조지아, 프랑스",
        "ko 정보 상자 국적(en 첫 문장 Georgian and French)",
    ),
    (567, "RU"): ("reject", None, None, "문서에 러시아 국적 없음"),
    (567, "US"): ("add", "ko", "국적 = 미국", "ko 정보 상자 국적"),
    (571, "DE"): ("reject", "en", "German-born Israeli-American pianist", "출생지(German-born)뿐"),
    (574, "US"): (
        "reject",
        "en",
        "Mehta retains his Indian citizenship",
        "en 본문: 미국 영주권자이고 인도 시민권을 유지",
    ),
    (583, "US"): ("add", "en", "He obtained American citizenship in 1985", "en 본문 시민권"),
    (585, "GB"): ("reject", None, None, "문서에 영국 국적 없음"),
    (601, "DE"): ("reject", None, None, "문서에 독일 국적 없음"),
    (615, "RU"): (
        "add",
        "en",
        "Category:Naturalized citizens of Russia",
        "en 「러시아로 귀화한 사람」 분류(첫 문장 Greek and Russian)",
    ),
    (632, "ES"): (
        "add",
        "en",
        "Barenboim holds citizenship in Argentina, Israel, Palestine, and Spain",
        "en 본문 시민권",
    ),
    (632, "IL"): (
        "add",
        "en",
        "Barenboim holds citizenship in Argentina, Israel, Palestine, and Spain",
        "en 본문 시민권",
    ),
    (632, "PS"): (
        "candidate",
        "en",
        "accepted honorary Palestinian citizenship",
        "en 본문이 「명예」 시민권이라고도 적어 애매",
    ),
    (634, "DE"): (
        "candidate",
        "en",
        "was a German and American conductor",
        "첫 문장 꾸밈말뿐, ko 는 미국만",
    ),
    (635, "CH"): (
        "candidate",
        "en",
        "is a French and Swiss conductor",
        "첫 문장 꾸밈말뿐, ko 문서 없음",
    ),
    (636, "CH"): ("reject", None, None, "문서에 스위스 국적 없음"),
    (645, "AT"): ("reject", None, None, "문서에 오스트리아 국적 없음"),
    (664, "HU"): (
        "candidate",
        "en",
        "being effectively stateless as a Hungarian exile",
        "ko 정보 상자는 헝가리를 적지만 en 은 망명 뒤 사실상 무국적이었다고 적음",
    ),
    (668, "AT"): (
        "add",
        "en",
        "he received the Austrian citizenship by presidential decree",
        "en 본문 시민권(1988)",
    ),
    (676, "IT"): (
        "add",
        "en",
        "while also retaining his previous Italian citizenship",
        "en 본문 시민권",
    ),
    (724, "FR"): ("reject", None, None, "문서에 프랑스 국적 없음"),
    (735, "UA"): ("reject", None, None, "en·ko 문서 없음"),
    (736, "FR"): ("reject", "ko", "프랑스 출신의 미국의 지휘자", "출생지(프랑스 출신)뿐"),
    (738, "US"): (
        "candidate",
        "en",
        "was an American conductor",
        "첫 문장 꾸밈말뿐, ko 는 헝가리 출신",
    ),
    (739, "US"): (
        "candidate",
        "en",
        "was a Czech and American classical pianist",
        "첫 문장 꾸밈말뿐, ko 문서 없음",
    ),
    (751, "AT"): ("reject", None, None, "문서에 오스트리아 국적 없음"),
    (752, "US"): (
        "add",
        "ko",
        "1920년 미국으로 건너가 1927년 귀화하였다",
        "ko 본문 귀화·정보 상자 국적 미국",
    ),
    (753, "SE"): (
        "add",
        "en",
        "She is a citizen of Switzerland and of Sweden",
        "en 본문 시민권(스위스는 P27 에 없어 넣지 않음)",
    ),
    (807, "US"): ("reject", None, None, "문서에 미국 국적 없음"),
    (810, "AT"): ("reject", None, None, "문서에 오스트리아 국적 없음"),
    (810, "IR"): (
        "candidate",
        "en",
        "is an Iranian Armenian composer and conductor",
        "첫 문장 꾸밈말뿐, ko 문서 없음",
    ),
    (817, "US"): ("add", "en", "He became an American citizen in 1985", "en 본문 시민권"),
    (822, "GB"): ("candidate", "en", "is an Australian and English guitarist", "첫 문장 꾸밈말뿐"),
    (824, "DE"): ("add", "en", "obtaining also German citizenship", "en 본문 시민권"),
    (827, "VE"): (
        "candidate",
        "en",
        "is a Venezuelan-Argentine classical pianist",
        "첫 문장 꾸밈말뿐, ko 문서 없음",
    ),
    (856, "AT"): ("reject", None, None, "문서에 오스트리아 국적 없음"),
    (860, "FR"): ("reject", None, None, "문서에 프랑스 국적 없음"),
    (862, "GB"): ("add", "ko", "국적 = 영국", "ko 정보 상자 국적(en 첫 문장 British conductor)"),
    (913, "GB"): ("add", "en", "He became a British citizen in 2015", "en 본문 시민권"),
}


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def main() -> None:
    root = sys.argv[1]
    ev = {(x["id"], x["code"]): x for x in load(os.path.join(root, "evidence.jsonl"))}
    if set(ev) != set(D):
        raise SystemExit(f"판정 빠짐 {sorted(set(ev) - set(D))}, 남음 {sorted(set(D) - set(ev))}")
    with open(os.path.join(root, "nationality_map.json"), encoding="utf-8") as f:
        nmap = json.load(f)
    out = []
    for key in sorted(D):
        verdict, lang, quote, why = D[key]
        x = ev[key]
        url = None
        text = None
        if quote is not None:
            hits = [h for h in x["hits"] if h["lang"] == lang and quote in h["text"]]
            if not hits:
                raise SystemExit(f"인용이 원문에 없음: {key} {quote!r}")
            url, text = hits[0]["url"], hits[0]["text"]
        out.append(
            {
                "id": key[0],
                "name": x["name"],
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
        os.path.join(root, "decisions", "second_nationality.jsonl"), "w", encoding="utf-8"
    ) as f:
        for r in out:
            f.write(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n")
    for v in ("add", "primary", "candidate", "reject"):
        rows = [r for r in out if r["verdict"] == v]
        print(v, len(rows), "people", len({r["id"] for r in rows}))


if __name__ == "__main__":
    main()
