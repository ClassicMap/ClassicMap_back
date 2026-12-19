"""새로 넣을 엔티티 id·식별자가 운영에 이미 있는지 읽기 전용으로 확인한다.

있으면 같은 사람이 다른 행으로 이미 들어와 있다는 뜻이라 migration 을 내지 않는다.
엔티티 id 규칙(강한 식별자 uuid5)이 운영 엔티티에 실제로 맞는지도 센다.
사용: python3 -I tools/check_prod.py <qp.sh 경로> <폴더>  → decisions/prod_check.json
"""

import json
import os
import subprocess
import sys
import uuid
from collections import defaultdict

STRONG = {"wikidata", "viaf", "isni", "lccn", "gnd", "musicbrainz_artist", "rism"}


def q(v: str) -> str:
    return "'" + v.replace("\\", "\\\\").replace("'", "''") + "'"


def main() -> None:
    qp, root = sys.argv[1], sys.argv[2]
    with open(os.path.join(root, "decisions", "entities.jsonl"), encoding="utf-8") as f:
        plan = [json.loads(x) for x in f if x.strip()]
    pairs = " OR ".join(
        f"(namespace = {q(ns)} AND external_id = {q(v)})"
        for p in plan
        for ns, v in p["identifiers"]
    )
    ids = ", ".join(q(p["entity_id"]) for p in plan)
    aids = ", ".join(str(p["artist_id"]) for p in plan)
    sql = (
        "SELECT 'identifier', namespace, external_id FROM external_identifiers WHERE "
        + pairs
        + f" UNION ALL SELECT 'entity', id, '' FROM authority_entities WHERE id IN ({ids})"
        + f" UNION ALL SELECT 'linked_artist', id, authority_entity_id FROM artists"
        f" WHERE id IN ({aids}) AND authority_entity_id IS NOT NULL"
        + " UNION ALL SELECT 'checked', COUNT(*), '' FROM artists"
    )
    out = subprocess.run([qp, sql], check=True, capture_output=True, text=True).stdout
    rows = [line.split("\t") for line in out.splitlines() if line.strip()]
    if not any(r[0] == "checked" for r in rows):
        raise SystemExit("운영 응답이 비었음")
    hits = [r for r in rows if r[0] != "checked"]

    out = subprocess.run(
        [qp, "SELECT authority_entity_id, namespace, external_id FROM external_identifiers"],
        check=True,
        capture_output=True,
        text=True,
    ).stdout
    keys: dict[str, list[str]] = defaultdict(list)
    for line in out.splitlines():
        eid, ns, value = line.split("\t")
        if ns in STRONG:
            keys[eid].append(f"{ns}:{value}")
    if not keys:
        raise SystemExit("운영 식별자 응답이 비었음")
    same = sum(
        str(uuid.uuid5(uuid.NAMESPACE_URL, "classicmap-entity:" + "|".join(sorted(v)))) == eid
        for eid, v in keys.items()
    )
    result = {
        "identifiers": sum(len(p["identifiers"]) for p in plan),
        "entities": len(plan),
        "hits": hits,
        "id_rule": {"entities": len(keys), "same": same},
    }
    with open(os.path.join(root, "decisions", "prod_check.json"), "w", encoding="utf-8") as f:
        json.dump(result, f, ensure_ascii=False, indent=1, sort_keys=True)
    print(result)
    if hits:
        raise SystemExit("운영에 이미 있는 값이 있음")


if __name__ == "__main__":
    main()
