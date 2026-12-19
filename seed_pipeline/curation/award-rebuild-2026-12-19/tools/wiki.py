"""위키백과·위키데이터 문서를 묶어 받아 raw/ 에 저장한다(받은 파일은 신뢰하지 않는 데이터).

- 위키 API 는 한 요청에 제목 여러 개를 묶어 받고, 요청 사이에 쉰다(429 피하기).
- User-Agent 는 저장소 6차 수집 도구(catalog-wave4-2026-10-12/tools/fetch.py)와 같은
  "ClassicMapResearch/1.0".
  연락처를 붙이려면 환경 변수 CLASSICMAP_UA_CONTACT 에 넣는다(파일·로그에는 남기지 않는다).
- 받은 문서는 raw/wiki/<lang>/<안전한 이름>.json 에 {title, pageid, revid, url, content} 로 저장하고
  raw/manifest.tsv 에 sha256 을 남긴다.

사용:
  python3 -I tools/wiki.py pages <lang> <titles.txt> <raw dir>
  python3 -I tools/wiki.py sitelinks <qids.txt> <out.json>
"""

import hashlib
import json
import os
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from typing import Any

_CONTACT = os.environ.get("CLASSICMAP_UA_CONTACT", "").strip()
UA = "ClassicMapResearch/1.0" + (f" ({_CONTACT})" if _CONTACT else "")
PAUSE = 1.5


def get_json(url: str) -> dict[str, Any]:
    for attempt in range(6):
        req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept": "application/json"})
        try:
            with urllib.request.urlopen(req, timeout=60) as resp:
                data: dict[str, Any] = json.loads(resp.read().decode("utf-8"))
                return data
        except urllib.error.HTTPError as err:
            if err.code in (429, 503):
                wait = int(err.headers.get("Retry-After") or 0) or 10 * (attempt + 1)
                time.sleep(wait)
                continue
            raise
    raise RuntimeError("too many retries: " + url)


def safe_name(title: str) -> str:
    return re.sub(r"[^\w\-.]+", "_", title, flags=re.UNICODE)[:150]


def record_manifest(raw_dir: str, path: str) -> None:
    with open(path, "rb") as f:
        digest = hashlib.sha256(f.read()).hexdigest()
    with open(os.path.join(raw_dir, "manifest.tsv"), "a", encoding="utf-8") as m:
        m.write(f"{digest}\t{os.path.relpath(path, raw_dir)}\n")


def fetch_pages(lang: str, titles: list[str], raw_dir: str) -> dict[str, str]:
    """요청 제목 → 실제 저장 제목(리다이렉트·정규화 반영). 없는 문서는 값이 ''."""
    out_dir = os.path.join(raw_dir, "wiki", lang)
    os.makedirs(out_dir, exist_ok=True)
    resolved: dict[str, str] = {}
    for start in range(0, len(titles), 20):
        chunk = titles[start : start + 20]
        params = {
            "action": "query",
            "format": "json",
            "formatversion": "2",
            "redirects": "1",
            "prop": "revisions",
            "rvprop": "ids|content",
            "rvslots": "main",
            "titles": "|".join(chunk),
        }
        cont: dict[str, Any] = {}
        mapping = {t: t for t in chunk}
        while True:
            url = f"https://{lang}.wikipedia.org/w/api.php?" + urllib.parse.urlencode(
                {**params, **cont}
            )
            data = get_json(url)
            q = data.get("query", {})
            for n in q.get("normalized", []):
                for k, v in list(mapping.items()):
                    if v == n["from"]:
                        mapping[k] = n["to"]
            for r in q.get("redirects", []):
                for k, v in list(mapping.items()):
                    if v == r["from"]:
                        mapping[k] = r["to"]
            for page in q.get("pages", []):
                if page.get("missing") or not page.get("revisions"):
                    continue
                rev = page["revisions"][0]
                content = rev.get("slots", {}).get("main", {}).get("content")
                if content is None:
                    continue
                rec = {
                    "title": page["title"],
                    "pageid": page["pageid"],
                    "revid": rev["revid"],
                    "url": f"https://{lang}.wikipedia.org/w/index.php?oldid={rev['revid']}",
                    "content": content,
                }
                path = os.path.join(out_dir, safe_name(page["title"]) + ".json")
                with open(path, "w", encoding="utf-8") as f:
                    json.dump(rec, f, ensure_ascii=False)
                record_manifest(raw_dir, path)
            time.sleep(PAUSE)
            if "continue" in data:
                cont = data["continue"]
                continue
            break
        for k, v in mapping.items():
            exists = os.path.exists(os.path.join(out_dir, safe_name(v) + ".json"))
            resolved[k] = v if exists else ""
    return resolved


def fetch_sitelinks(qids: list[str]) -> dict[str, Any]:
    out: dict[str, Any] = {}
    for start in range(0, len(qids), 50):
        chunk = qids[start : start + 50]
        url = "https://www.wikidata.org/w/api.php?" + urllib.parse.urlencode(
            {
                "action": "wbgetentities",
                "format": "json",
                "props": "sitelinks",
                "sitefilter": "enwiki|kowiki|dewiki|frwiki",
                "ids": "|".join(chunk),
            }
        )
        data = get_json(url)
        for qid, ent in data.get("entities", {}).items():
            out[qid] = {k: v["title"] for k, v in ent.get("sitelinks", {}).items()}
        time.sleep(PAUSE)
    return out


def fetch_revisions(lang: str, revids: list[int], raw_dir: str) -> None:
    """고정 판(revid)을 50개씩 묶어 받아 raw/wiki/<lang>/ 에 둔다. 근거 링크와 같은 판이 된다."""
    out_dir = os.path.join(raw_dir, "wiki", lang)
    os.makedirs(out_dir, exist_ok=True)
    for start in range(0, len(revids), 50):
        chunk = revids[start : start + 50]
        params = {
            "action": "query",
            "format": "json",
            "formatversion": "2",
            "prop": "revisions",
            "rvprop": "ids|content",
            "rvslots": "main",
            "revids": "|".join(str(r) for r in chunk),
        }
        data = get_json(f"https://{lang}.wikipedia.org/w/api.php?" + urllib.parse.urlencode(params))
        for page in data.get("query", {}).get("pages", []):
            for rev in page.get("revisions", []):
                content = rev.get("slots", {}).get("main", {}).get("content")
                if content is None:
                    continue
                rec = {
                    "title": page["title"],
                    "pageid": page["pageid"],
                    "revid": rev["revid"],
                    "url": f"https://{lang}.wikipedia.org/w/index.php?oldid={rev['revid']}",
                    "content": content,
                }
                path = os.path.join(out_dir, safe_name(page["title"]) + ".json")
                with open(path, "w", encoding="utf-8") as f:
                    json.dump(rec, f, ensure_ascii=False)
                record_manifest(raw_dir, path)
        time.sleep(PAUSE)


def fetch_qids(lang: str, titles: list[str]) -> dict[str, str]:
    """문서 제목 → 위키데이터 QID. 넘겨주기와 정규화를 따라가고, 없는 문서는 빠진다."""
    out: dict[str, str] = {}
    for start in range(0, len(titles), 50):
        chunk = titles[start : start + 50]
        params = {
            "action": "query",
            "format": "json",
            "formatversion": "2",
            "redirects": "1",
            "prop": "pageprops",
            "ppprop": "wikibase_item",
            "titles": "|".join(chunk),
        }
        data = get_json(f"https://{lang}.wikipedia.org/w/api.php?" + urllib.parse.urlencode(params))
        q = data.get("query", {})
        mapping = {t: t for t in chunk}
        for key in ("normalized", "redirects"):
            for n in q.get(key, []):
                for k, v in list(mapping.items()):
                    if v == n["from"]:
                        mapping[k] = n["to"]
        found = {
            p["title"]: p["pageprops"]["wikibase_item"]
            for p in q.get("pages", [])
            if p.get("pageprops", {}).get("wikibase_item")
        }
        for k, v in mapping.items():
            if v in found:
                out[k] = found[v]
        time.sleep(PAUSE)
    return out


def fetch_redirects(lang: str, titles: list[str]) -> dict[str, list[str]]:
    """문서 제목 → 그 문서로 오는 넘겨주기 제목들(위키백과가 정한 것). 링크 대상 해소에 쓴다.

    문서의 한 절로 가는 넘겨주기(예: 악단 안의 실내악단 → 악단 문서의 절)는 다른 대상이라 뺀다.
    """
    out: dict[str, list[str]] = {t: [] for t in titles}
    for start in range(0, len(titles), 50):
        chunk = titles[start : start + 50]
        params = {
            "action": "query",
            "format": "json",
            "formatversion": "2",
            "prop": "redirects",
            "rdprop": "title|fragment",
            "rdnamespace": "0",
            "rdlimit": "max",
            "titles": "|".join(chunk),
        }
        cont: dict[str, Any] = {}
        while True:
            url = f"https://{lang}.wikipedia.org/w/api.php?" + urllib.parse.urlencode(
                {**params, **cont}
            )
            data = get_json(url)
            for page in data.get("query", {}).get("pages", []):
                for rd in page.get("redirects", []):
                    if rd.get("fragment"):
                        continue
                    out.setdefault(page["title"], []).append(rd["title"])
            time.sleep(PAUSE)
            if "continue" in data:
                cont = data["continue"]
                continue
            break
    return out


def main() -> None:
    mode = sys.argv[1]
    if mode == "pages":
        lang, titles_file, raw_dir = sys.argv[2], sys.argv[3], sys.argv[4]
        with open(titles_file, encoding="utf-8") as f:
            titles = [t.strip() for t in f if t.strip()]
        resolved = fetch_pages(lang, titles, raw_dir)
        print(json.dumps(resolved, ensure_ascii=False, indent=1))
    elif mode == "sitelinks":
        with open(sys.argv[2], encoding="utf-8") as f:
            qids = [t.strip() for t in f if t.strip()]
        with open(sys.argv[3], "w", encoding="utf-8") as f:
            json.dump(fetch_sitelinks(qids), f, ensure_ascii=False, indent=1)
    elif mode == "revisions":
        lang, revs_file, raw_dir = sys.argv[2], sys.argv[3], sys.argv[4]
        with open(revs_file, encoding="utf-8") as f:
            fetch_revisions(lang, [int(t) for t in f if t.strip()], raw_dir)
    elif mode == "qids":
        lang, titles_file, out_file = sys.argv[2], sys.argv[3], sys.argv[4]
        with open(titles_file, encoding="utf-8") as f:
            titles = [t.strip() for t in f if t.strip()]
        with open(out_file, "w", encoding="utf-8") as f:
            json.dump(fetch_qids(lang, titles), f, ensure_ascii=False, indent=1, sort_keys=True)
    elif mode == "redirects":
        lang, titles_file, out_file = sys.argv[2], sys.argv[3], sys.argv[4]
        with open(titles_file, encoding="utf-8") as f:
            titles = [t.strip() for t in f if t.strip()]
        with open(out_file, "w", encoding="utf-8") as f:
            json.dump(
                fetch_redirects(lang, titles), f, ensure_ascii=False, indent=1, sort_keys=True
            )
    else:
        raise SystemExit("unknown mode")


if __name__ == "__main__":
    main()
