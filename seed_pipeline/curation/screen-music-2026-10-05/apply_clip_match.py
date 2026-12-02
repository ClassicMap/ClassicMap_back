"""clip-match.json 의 판정을 titles.jsonl 의 officialClip.match 로 옮긴다.

build_titles.py 가 쓰는 스냅숏(composers·pieces·composer-map.json)은 저장소에 없어서
titles.jsonl 을 다시 만들 수 없다. 그래서 이미 있는 titles.jsonl 에 판정만 덧붙인다.
같은 판정으로 다시 돌리면 바뀌는 줄이 없다. build_titles.py 도 같은 파일을 읽는다.

    python3 apply_clip_match.py            # titles.jsonl 을 고친다
    python3 apply_clip_match.py --check    # 고칠 곳이 있으면 1 로 끝난다
"""

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
TITLES = HERE / "titles.jsonl"
MATCHES = json.loads((HERE / "clip-match.json").read_text())
ALLOWED = {"scene", "related"}


def main() -> int:
    check = "--check" in sys.argv[1:]
    lines = TITLES.read_text().splitlines()
    seen = set()
    changed = 0
    out = []
    for line in lines:
        title = json.loads(line)
        for cue in title["cues"]:
            clip = cue.get("officialClip")
            if not clip:
                continue
            ref = f"{title['slug']}/{cue['key']}"
            judged = MATCHES.get(ref)
            if judged is None:
                print(f"!! 판정 없음: {ref}")
                return 2
            if judged["match"] not in ALLOWED:
                print(f"!! match 값이 이상함: {ref} {judged['match']}")
                return 2
            seen.add(ref)
            if clip.get("match") != judged["match"]:
                clip["match"] = judged["match"]
                changed += 1
        out.append(json.dumps(title, ensure_ascii=False))
    unused = sorted(set(MATCHES) - seen)
    for ref in unused:
        print(f"!! 클립 없는 판정: {ref}")
    if unused:
        return 2
    if check:
        print(f"고칠 클립 {changed}")
        return 1 if changed else 0
    TITLES.write_text("\n".join(out) + "\n")
    print(f"match 를 적은 클립 {changed} / 판정 {len(MATCHES)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
