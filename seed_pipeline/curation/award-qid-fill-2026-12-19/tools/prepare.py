"""확정한 QID 를 award-rebuild 도구가 읽는 꼴로 합친다.

운영에 202612190002 를 넣은 뒤의 상태를 흉내 낸다.

- artists.jsonl: decisions/qid.jsonl 에서 confirm 인 연주자에 wikidata 를 채운다.
- raw/wd/artists.json: #208 스냅샷에 확정한 QID 의 항목(qidfill_entities.json)을 더한다.
- raw/wd/redirects_<lang>.json: #208 스냅샷에 그 연주자 문서로 오는 넘겨주기
  (qidfill_redirects_<lang>.json)를 더한다.
두 번 돌려도 결과가 같다(이미 있는 값은 덮지 않고 같은지 확인한다).

사용: python3 -I tools/prepare.py <폴더>
"""

import json
import os
import sys
from typing import Any


def load_jsonl(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def write_json(path: str, data: Any) -> None:
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, sort_keys=True)


def main() -> None:
    root = sys.argv[1]
    wd = os.path.join(root, "raw", "wd")
    confirm = {
        d["artist_id"]: d["qid"]
        for d in load_jsonl(os.path.join(root, "decisions", "qid.jsonl"))
        if d["verdict"] == "confirm"
    }
    artists = load_jsonl(os.path.join(root, "artists.jsonl"))
    for a in artists:
        if a["id"] in confirm:
            if a["wikidata"] not in (None, [confirm[a["id"]]]):
                raise SystemExit(f"{a['id']} 에 이미 다른 QID: {a['wikidata']}")
            a["wikidata"] = [confirm[a["id"]]]
    with open(os.path.join(root, "artists.jsonl"), "w", encoding="utf-8") as f:
        for a in artists:
            f.write(json.dumps(a, ensure_ascii=False, sort_keys=True) + "\n")

    with open(os.path.join(wd, "artists.json"), encoding="utf-8") as f:
        ents: dict[str, Any] = json.load(f)
    with open(os.path.join(wd, "qidfill_entities.json"), encoding="utf-8") as f:
        new: dict[str, Any] = json.load(f)
    missing = set(confirm.values()) - set(new)
    if missing:
        raise SystemExit(f"qidfill_entities.json 에 확정 QID 가 없음: {sorted(missing)}")
    # 받아 둔 항목 가운데 확정한 것만 더한다(보류로 돌린 사람은 잇지 않음)
    new = {q: e for q, e in new.items() if q in set(confirm.values())}
    titles = {
        lang: {e.get("sitelinks", {}).get(f"{lang}wiki", {}).get("title") for e in new.values()}
        for lang in ("en", "ko", "de", "fr")
    }
    for q, e in new.items():
        if q in ents and ents[q] != e:
            raise SystemExit(f"{q} 가 #208 스냅샷과 다름")
        ents[q] = e
    write_json(os.path.join(wd, "artists.json"), ents)

    for lang in ("en", "ko", "de", "fr"):
        path = os.path.join(wd, f"redirects_{lang}.json")
        with open(path, encoding="utf-8") as f:
            rd: dict[str, list[str]] = json.load(f)
        with open(os.path.join(wd, f"qidfill_redirects_{lang}.json"), encoding="utf-8") as f:
            add: dict[str, list[str]] = json.load(f)
        for title, sources in add.items():
            if title not in titles[lang]:
                continue
            if title in rd and sorted(rd[title]) != sorted(sources):
                raise SystemExit(f"{lang}:{title} 넘겨주기가 #208 스냅샷과 다름")
            rd[title] = sources
        write_json(path, rd)
    print("confirm", len(confirm))


if __name__ == "__main__":
    main()
