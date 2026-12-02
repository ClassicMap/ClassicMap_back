# ruff: noqa: E501 — SQL 줄과 한국어 설명은 한 줄로 둔다.
"""글래스·나이먼·킬라르·멀리 '기타' 갈래의 영화 음악 큐를 사운드트랙 음반(release group)으로 묶을 안을 만든다.

입력(모두 src/, 네트워크는 MusicBrainz 캐시만 씀):
  candidates.tsv      F6 목록(갈래 빈 보이는 작품 795곡 분류)
  pieces.tsv          네 작곡가 작품(시험 DB = 운영 덤프)
  parts.tsv           네 작곡가 작품의 part
  composer_rgs.json   작곡가가 음반 아티스트인 음반(F6 수집)
  ensemble_rgs.json   Michael Nyman Band·Philip Glass Ensemble 등 앙상블 이름으로 낸 음반
  unmatched_rgs.json  '음반 못 찾음' 곡의 녹음이 실린 음반(작품 → 녹음 → 음반)
  composer_works.json 작곡가의 MB 작품 목록(트랙이 이 작곡가 곡인지 볼 때)
  screen_works.json   위키데이터에서 이 작곡가가 음악을 맡은(P86) 영화·TV(한국어 위키백과 제목)
  wd_years.json       그 영화들의 첫 공개 연도(P577)

음반으로 보는 것: MB 유형에 Soundtrack 이 있거나, 제목이 위키데이터에서 이 작곡가가 음악을 맡은
영화·TV 이름과 같은 음반(「Man With a Movie Camera」처럼 유형이 Album 뿐인 영화 음악 음반).

곡마다 음반 고르기: 녹음(작품 연결)과 트랙 제목(정규화해서 같고, 그 제목이 이 작곡가 음반들에서
영화 하나에만 나올 때) 둘 다로 찾은 음반 중 모음집·실황·리믹스가 아닌 것, 먼저 나온 것, 곡이 많이
실린 것 순. 모음집·실황에만 있는 곡과 part 를 가진 작품(그 자체가 묶음)은 묶지 않는다.

출력: groups.json(묶음마다 음반·곡·트랙), groups_draft.tsv(사람이 볼 표).
사용(seed_pipeline 에서): uv run python curation/soundtrack-albums-2026-12-03/plan.py
"""

import csv
import json
import os
import sys
from collections import defaultdict
from typing import Any

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "src")
sys.path.insert(0, os.path.join(HERE, "..", "catalog-wave6-2026-11-10", "tools"))
import film_catalog as fc  # type: ignore[import-not-found]  # noqa: E402
from fetch import mb  # type: ignore[import-not-found]  # noqa: E402

csv.field_size_limit(10_000_000)
NAMES = {"93": "글래스", "280": "나이먼", "290": "킬라르", "293": "멀리"}
BIND = {"사운드트랙 음반 곡(묶을 후보)", "사운드트랙+연주회 신호(확인)"}
LOOK_MORE = {"음반 못 찾음(판단 보류)", "음반 못 찾음·MB 가 영화음악/상위 작품으로 봄"}
ODD = ("Compilation", "Live", "Remix", "DJ-mix")
# 옛 곡을 다시 실은 영화 음반: 곡의 원래 영화 음반이 따로 있으니 그릇으로 쓰지 않는다.
#   Man on Wire(2008): 「Fish Beach」·「Memorial」·「Drowning by Number 2」·「History of the Insipid」 등 옛 곡 모음
#   McQueen(2018): 트랙 이름이 「Sky's the Limit: Chasing Sheep Is Best Left to Shepherds」처럼 옛 곡(이미 33888 묶음)
REUSE = {"0ca2480c-dc75-4602-8eed-e09294c18c9e", "27d9e9e1-0422-4fc9-9c47-b4f0aa180456"}


def tsv(name: str) -> list[dict[str, str]]:
    with open(os.path.join(SRC, name), encoding="utf-8") as handle:
        return list(csv.DictReader(handle, delimiter="\t", quoting=csv.QUOTE_NONE))


def load(name: str) -> Any:
    with open(os.path.join(SRC, name), encoding="utf-8") as handle:
        return json.load(handle)


def norm(text: str) -> str:
    return str(fc.auto.normal_title(text or ""))


def release_tracks(release_id: str) -> tuple[str | None, list[dict[str, Any]]]:
    data = mb("release/" + release_id, {"inc": "recordings+work-rels+recording-level-rels"}) or {}
    tracks = []
    for medium in data.get("media", []):
        for track in medium.get("tracks", []):
            works = [
                rel["work"]["id"]
                for rel in (track.get("recording") or {}).get("relations", [])
                if rel.get("target-type") == "work" and rel.get("type") == "performance"
            ]
            tracks.append({"title": track.get("title") or "", "works": works})
    return data.get("date"), tracks


def main() -> None:
    pieces = {r["id"]: r for r in tsv("pieces.tsv")}
    parts: dict[str, list[dict[str, str]]] = defaultdict(list)
    for r in tsv("parts.tsv"):
        parts[r["piece_id"]].append(r)
    cands = tsv("candidates.tsv")
    composer_works: dict[str, dict[str, str]] = load("composer_works.json")
    screens: dict[str, list[dict[str, Any]]] = load("screen_works.json")
    years: dict[str, int] = load("wd_years.json")

    work_to_piece: dict[str, str] = {}
    for pid, p in pieces.items():
        for m in (p["mbids"] or "").split(","):
            if m and m != "NULL":
                work_to_piece[m] = pid

    # 음반 모음
    rgs: dict[str, dict[str, Any]] = {}

    def add(
        cid: str, gid: str, title: str, types: list[str | None], release: str, via: str
    ) -> None:
        if gid in rgs or gid in REUSE:
            return
        screen = fc.match_screen(title, screens[cid])
        if "Soundtrack" not in types and screen is None:
            return
        rgs[gid] = {
            "cid": cid,
            "title": title,
            "types": [t for t in types if t],
            "release": release,
            "via": via,
            "screen": screen,
        }

    for cid, listed in load("composer_rgs.json").items():
        for gid, g in listed.items():
            add(cid, gid, g["title"], g["types"], g.get("release") or "", "composer")
    for cid, listed in load("ensemble_rgs.json").items():
        for gid, g in listed.items():
            add(cid, gid, g["title"], g["types"], g["release"], "ensemble")
    found: dict[str, list[dict[str, Any]]] = defaultdict(list)
    for pid, rows in load("unmatched_rgs.json").items():
        for r in rows:
            found[r["rg"]].append({**r, "cid": pieces[pid]["composer_id"]})
    for gid, rows in found.items():
        best = sorted(
            rows,
            key=lambda r: (r.get("status") != "Official", r.get("date") or "9999", r["release"]),
        )[0]
        add(best["cid"], gid, best["rg_title"], best["types"], best["release"], "work-recording")
    for gid, g in rgs.items():
        if not g["release"]:
            # F6 은 사운드트랙 음반만 대표 판을 골라 두었다. 영화 이름으로 들어온 음반은 여기서 고른다.
            page = mb("release", {"release-group": gid, "limit": 100}) or {}
            g["release"] = sorted(page.get("releases", []), key=fc.release_rank)[0]["id"]
        g["date"], g["tracks"] = release_tracks(g["release"])
        g["odd"] = any(t in g["types"] for t in ODD)
        s = g["screen"]
        g["film"] = "wd:" + s["qid"] if s else "t:" + norm(fc.film_title(g["title"]))

    # 묶을 곡: 묶을 후보·확인 + 못 찾은 곡. part 를 가진 작품은 그 자체가 묶음이라 뺀다.
    rows = {r["piece_id"]: r for r in cands if r["분류"] in BIND or r["분류"] in LOOK_MORE}
    containers_in_cands = {pid for pid in rows if parts.get(pid)}
    seeds = {pid: r for pid, r in rows.items() if pid not in containers_in_cands}

    seed_rgs: dict[str, dict[str, str]] = defaultdict(dict)  # piece -> rg -> how
    for gid, g in rgs.items():
        for t in g["tracks"]:
            for w in t["works"]:
                hit = work_to_piece.get(w)
                if hit is not None and hit in seeds and pieces[hit]["composer_id"] == g["cid"]:
                    seed_rgs[hit][gid] = "work"
    # 트랙 제목: 이 작곡가 음반들에서 그 제목이 영화 하나에만 나오면
    title_films: dict[tuple[str, str], set[str]] = defaultdict(set)
    title_rgs: dict[tuple[str, str], set[str]] = defaultdict(set)
    for gid, g in rgs.items():
        if g["odd"]:
            continue  # 모음집·실황은 같은 곡을 여러 영화에서 모으니 제목 근거로 쓰지 않는다
        for t in g["tracks"]:
            for k in {norm(t["title"]), norm(fc.track_name(t["title"], g["title"]))} - {""}:
                title_films[(g["cid"], k)].add(g["film"])
                title_rgs[(g["cid"], k)].add(gid)
    for pid in seeds:
        cid = pieces[pid]["composer_id"]
        for k in {norm(pieces[pid]["title_en"]), norm(pieces[pid]["title"])} - {""}:
            if len(title_films.get((cid, k), set())) == 1:
                for gid in title_rgs[(cid, k)]:
                    seed_rgs[pid].setdefault(gid, "title")

    def count(gid: str) -> int:
        return sum(1 for s in seed_rgs.values() if gid in s)

    def rank(gid: str) -> tuple[bool, str, int, str]:
        g = rgs[gid]
        return (g["odd"], g["date"] or "9999", -count(gid), gid)

    chosen: dict[str, str] = {}
    only_odd: list[str] = []
    for pid, seed_found in seed_rgs.items():
        pick = sorted(seed_found, key=rank)[0]
        if rgs[pick]["odd"]:
            only_odd.append(pid)
            continue
        chosen[pid] = pick

    groups: dict[str, dict[str, Any]] = {}
    for pid, gid in chosen.items():
        g = rgs[gid]
        key = f"{g['cid']}:{g['film']}"
        grp = groups.setdefault(
            key, {"cid": g["cid"], "rgs": [], "seeds": [], "screen": g["screen"]}
        )
        if gid not in grp["rgs"]:
            grp["rgs"].append(gid)
        grp["seeds"].append(pid)

    for grp in groups.values():
        cid = grp["cid"]
        works = composer_works.get(cid, {})
        grp["rgs"].sort(key=rank)
        tracks: list[dict[str, Any]] = []
        seen: set[str] = set()
        for gid in grp["rgs"]:
            for t in rgs[gid]["tracks"]:
                mine = [
                    w
                    for w in t["works"]
                    if w in works
                    or pieces.get(work_to_piece.get(w, ""), {}).get("composer_id") == cid
                ]
                fresh = [w for w in mine if w not in seen]
                if mine and not fresh:
                    continue
                name = fc.track_name(t["title"], rgs[gid]["title"])
                if not mine:
                    # 작품 연결이 없는 트랙: 곡이 제목으로 이어질 때만 넣는다
                    keyed = [
                        pid
                        for pid in grp["seeds"]
                        if seed_rgs[pid].get(gid) == "title"
                        and norm(name)
                        in {norm(pieces[pid]["title_en"]), norm(pieces[pid]["title"])}
                    ]
                    if keyed and keyed[0] not in seen:
                        seen.add(keyed[0])
                        tracks.append(
                            {"key": "piece:" + keyed[0], "name": name, "piece": keyed[0], "rg": gid}
                        )
                    continue
                for w in fresh:
                    seen.add(w)
                    hit = work_to_piece.get(w)
                    tracks.append(
                        {
                            "key": "musicbrainz:" + w,
                            "name": name if len(fresh) == 1 else works.get(w, name),
                            "piece": hit if hit in grp["seeds"] else None,
                            "other_piece": hit if hit and hit not in grp["seeds"] else None,
                            "rg": gid,
                        }
                    )
        # 제목으로 찾은 곡은 작품 연결이 다른 트랙이라도 이름이 같은 빈 트랙에 붙인다
        for pid in grp["seeds"]:
            if any(t.get("piece") == pid for t in tracks):
                continue
            keys = {norm(pieces[pid]["title_en"]), norm(pieces[pid]["title"])} - {""}
            for t in tracks:
                if t.get("piece") is None and norm(t["name"]) in keys:
                    t["piece"] = pid
                    t["by_title"] = True
                    break
        grp["tracks"] = tracks
        grp["missing"] = [pid for pid in grp["seeds"] if not any(t["piece"] == pid for t in tracks)]
        grp["rg_info"] = [
            {
                "id": gid,
                "title": rgs[gid]["title"],
                "types": rgs[gid]["types"],
                "date": rgs[gid]["date"],
                "release": rgs[gid]["release"],
                "via": rgs[gid]["via"],
            }
            for gid in grp["rgs"]
        ]
        s = grp["screen"]
        grp["kowiki"] = fc.korean_title(s["kowiki"]) if s else None
        grp["kind"] = (
            ("film" if s["film"] else "tv" if s["tv"] else "game" if s["game"] else "") if s else ""
        )
        grp["year"] = min(
            (years[q] for q in (s["qid"].split(",") if s else []) if q in years), default=None
        )

    out = dict(sorted(groups.items(), key=lambda kv: (kv[1]["cid"], -len(kv[1]["seeds"]))))
    unbound = sorted(set(seeds) - set(chosen) - set(only_odd), key=int)
    with open(os.path.join(HERE, "groups.json"), "w", encoding="utf-8") as handle:
        json.dump(
            {
                "groups": out,
                "only_compilation": sorted(only_odd, key=int),
                "unbound": unbound,
                "containers_in_candidates": sorted(containers_in_cands, key=int),
                "seed_rgs": seed_rgs,
            },
            handle,
            ensure_ascii=False,
            indent=1,
        )
    with open(os.path.join(HERE, "groups_draft.tsv"), "w", encoding="utf-8") as handle:
        w = csv.writer(handle, delimiter="\t", lineterminator="\n")
        w.writerow(
            [
                "key",
                "작곡가",
                "곡",
                "트랙",
                "음반",
                "유형",
                "날짜",
                "위키데이터",
                "종류",
                "한국어 위키",
                "연도",
                "via",
            ]
        )
        for key, g in out.items():
            w.writerow(
                [
                    key,
                    NAMES[g["cid"]],
                    f"{len(g['seeds']) - len(g['missing'])}/{len(g['seeds'])}",
                    len(g["tracks"]),
                    " / ".join(r["title"] for r in g["rg_info"]),
                    " / ".join("+".join(r["types"]) for r in g["rg_info"]),
                    g["rg_info"][0]["date"],
                    g["screen"]["qid"] if g["screen"] else "",
                    g["kind"],
                    g["kowiki"] or "",
                    g["year"] or "",
                    ",".join(sorted({r["via"] for r in g["rg_info"]})),
                ]
            )
    print(
        len(out),
        "groups;",
        sum(len(g["seeds"]) for g in out.values()),
        "seeds;",
        len(only_odd),
        "only compilation;",
        len(unbound),
        "unbound;",
        len(containers_in_cands),
        "containers",
    )


if __name__ == "__main__":
    main()
