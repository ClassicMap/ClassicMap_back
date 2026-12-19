"""확정한 QID 로 연주자를 엔티티에 잇는 migration 과, 그 연주자의 새 수상 줄 migration 을 만든다.

1) 엔티티 잇기(202612190002): 202610110001 의 WDR 교향악단(artists 341)과 같은 방식.
   - authority_entities.id 는 강한 식별자('ns:value')를 정렬해 이은 문자열의 uuid5
     (NAMESPACE_URL, 'classicmap-entity:' 접두)다. 식별자는 그 위키데이터 항목에 실린 값만 쓴다.
   - entity_names 에는 우리 artists 행의 이름(ko·en)을 그대로 넣는다(화면 이름이 바뀌지 않게).
   - external_identifiers 는 한 줄에 하나씩 넣어 문장마다 영향 행 수가 1 이 되게 한다.
   - artists 는 id·authority_entity_id IS NULL·english_name·origin 이 내보낸 때와 같고,
     그 엔티티에 이어진 다른 행이 없을 때만 잇는다.
2) 수상 줄(202612190003): award-rebuild 도구의 build 결과 가운데 넣기만. 지우기·고치기가 있거나
   확정하지 않은 연주자의 줄이 섞이면 멈춘다.
두 번 넣어도 모든 문장이 0줄이다.

사용: python3 -I tools/make_migrations.py <폴더> <엔티티 .sql> <수상 .sql>
"""

import json
import os
import sys
import uuid
from typing import Any

sys.path.insert(
    0,
    os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "..", "..", "award-rebuild-2026-12-19", "tools"
    ),
)
from make_migration import COLS, LIMITS, lit

STRONG = {
    "P214": "viaf",
    "P227": "gnd",
    "P213": "isni",
    "P244": "lccn",
    "P434": "musicbrainz_artist",
    "P5504": "rism",
}


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def identifiers(qid: str, entity: dict[str, Any]) -> list[tuple[str, str]]:
    out = [("wikidata", qid)]
    for prop, ns in STRONG.items():
        for c in entity.get("claims", {}).get(prop, []):
            if c.get("rank") == "deprecated":
                continue
            v = c.get("mainsnak", {}).get("datavalue", {}).get("value")
            if isinstance(v, str):
                out.append((ns, v.replace(" ", "")))
    return sorted(set(out))


def entity_id(ids: list[tuple[str, str]]) -> str:
    key = "classicmap-entity:" + "|".join(sorted(f"{n}:{v}" for n, v in ids))
    return str(uuid.uuid5(uuid.NAMESPACE_URL, key))


def entity_sql(a: dict[str, Any], qid: str, eid: str, ids: list[tuple[str, str]]) -> list[str]:
    e = lit(eid)
    out = [
        f"-- {a['english_name']} ({qid}) → artists {a['id']}",
        "INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)",
        f"SELECT {e}, 'person', 'IDENTIFIERS_MATCHED', 'manual', 1",
        f"WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing"
        f" WHERE existing.id = {e});",
    ]
    for locale, name in (("en", a["english_name"]), ("ko", a["name"])):
        out += [
            "INSERT INTO entity_names",
            "    (authority_entity_id, locale, name_kind, name_value, normalized_value,"
            " is_preferred, origin, editor_locked)",
            f"SELECT {e}, '{locale}', 'canonical', {lit(name)}, {lit(name.lower())}, 1,"
            " 'manual', 1",
            "WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind"
            " FROM entity_names) existing",
            f"    WHERE existing.authority_entity_id = {e} AND existing.locale = '{locale}'"
            " AND existing.name_kind = 'canonical');",
        ]
    for ns, v in ids:
        out += [
            "INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)",
            f"SELECT {e}, '{ns}', {lit(v)}",
            "WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id"
            " FROM external_identifiers) existing",
            f"    WHERE existing.namespace = '{ns}' AND existing.external_id = {lit(v)});",
        ]
    out += [
        f"UPDATE artists artist SET artist.authority_entity_id = {e}",
        f"WHERE artist.id = {a['id']} AND artist.authority_entity_id IS NULL",
        f"  AND artist.english_name = {lit(a['english_name'])}"
        f" AND artist.origin = {lit(a['origin'])}",
        "  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked"
        f" WHERE linked.authority_entity_id = {e});",
        "",
    ]
    return out


def main() -> None:
    root, out_entities, out_awards = sys.argv[1], sys.argv[2], sys.argv[3]
    artists = {a["id"]: a for a in load(os.path.join(root, "artists.jsonl"))}
    decisions = load(os.path.join(root, "decisions", "qid.jsonl"))
    confirm = [d for d in decisions if d["verdict"] == "confirm"]
    with open(os.path.join(root, "raw", "wd", "qidfill_entities.json"), encoding="utf-8") as f:
        ents: dict[str, Any] = json.load(f)

    lines = [
        "-- QID 가 없던 보이는 연주자 24명 가운데 위키데이터 항목을 확정한 "
        f"{len(confirm)}명을 엔티티에 잇는다(award-qid-fill-2026-12-19).",
        "-- 확정 근거(근거 있는 기존 수상 줄·DB 음반·bio 의 구체 사실과 위키백과 문서 대조)는",
        "-- seed_pipeline/curation/award-qid-fill-2026-12-19/decisions/qid.jsonl 에 있다.",
        "-- 이름만으로 확정한 연주자는 없다. 나머지 "
        f"{len(decisions) - len(confirm)}명은 보류(같은 파일에 이유).",
        "-- 엔티티 id 는 식별자 집합의 uuid5(202610110001 과 같은 규칙),",
        "-- 이름은 우리 artists 행 그대로다.",
        "",
    ]
    plan: list[dict[str, Any]] = []
    for d in sorted(confirm, key=lambda x: x["artist_id"]):
        a = artists[d["artist_id"]]
        if a["authority_entity_id"] is not None:
            raise SystemExit(f"{a['id']} 는 이미 엔티티가 있음")
        ids = identifiers(d["qid"], ents[d["qid"]])
        eid = entity_id(ids)
        plan.append({"artist_id": a["id"], "qid": d["qid"], "entity_id": eid, "identifiers": ids})
        lines += entity_sql(a, d["qid"], eid, ids)
    with open(out_entities, "w", encoding="utf-8") as f:
        f.write("\n".join(lines).rstrip("\n") + "\n")
    with open(os.path.join(root, "decisions", "entities.jsonl"), "w", encoding="utf-8") as f:
        for p in plan:
            f.write(json.dumps(p, ensure_ascii=False, sort_keys=True) + "\n")

    ok = {d["artist_id"] for d in confirm}
    for name in ("delete", "update"):
        if load(os.path.join(root, "decisions", f"{name}.jsonl")):
            raise SystemExit(f"{name}.jsonl 이 비어 있지 않음: 기존 줄을 건드리면 안 됨")
    inserts = load(os.path.join(root, "decisions", "insert.jsonl"))
    stray = sorted({r["artist_id"] for r in inserts} - ok)
    if stray:
        raise SystemExit(f"확정하지 않은 연주자의 새 줄: {stray}")
    alines = [
        f"-- 202612190002 로 엔티티에 이은 연주자 {len(ok)}명의 수상을",
        "-- #208 과 같은 범위·원칙으로 모아 넣는다.",
        "-- 위키백과 수상자 목록의 문서 링크→위키데이터 QID→artists 로만 이었다",
        "-- (이름만으로 잇지 않음).",
        "-- 운영 2,368줄과 같은 연주자·상·해·부문 줄은 넣지 않는다.",
        "-- 기존 줄은 지우거나 고치지 않는다.",
        f"-- 넣기 {len(inserts)}줄. 근거·후보는",
        "-- seed_pipeline/curation/award-qid-fill-2026-12-19/ 에 있다.",
        "",
    ]
    for r in sorted(inserts, key=lambda x: (x["artist_id"], x["award_name"], x["year"])):
        for c, n in LIMITS.items():
            v = r.get(c)
            if v is not None and len(str(v)) > n:
                raise SystemExit(f"{c} too long: {v!r}")
        # category_en 이 없는 옛 산출(build 를 고치기 전)도 읽히게 get 으로 꺼낸다
        values = ", ".join(lit(r.get(c)) if c != "artist_id" else "a.id" for c in COLS)
        alines.append(
            f"INSERT INTO artist_awards ({', '.join(COLS)})\n"
            f"SELECT {values}\n"
            f"FROM artists a WHERE a.id = {r['artist_id']} AND NOT EXISTS ("
            f"SELECT 1 FROM artist_awards x WHERE x.artist_id = {r['artist_id']}"
            f" AND x.award_name = {lit(r['award_name'])} AND x.year <=> {lit(r['year'])}"
            f" AND x.category <=> {lit(r['category'])});"
        )
    with open(out_awards, "w", encoding="utf-8") as f:
        f.write("\n".join(alines) + "\n")
    print("entities", len(plan), "identifiers", sum(len(p["identifiers"]) for p in plan))
    print("award inserts", len(inserts))


if __name__ == "__main__":
    main()
