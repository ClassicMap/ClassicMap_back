-- 차이콥스키 피아노 협주곡 1번(작품 159) 전체 연주 시범에 필요한 피아니스트 한 명을 등록한다.
--
--   밴 클라이번 (Van Cliburn, Q366355) — 1958년 제1회 차이콥스키 콩쿠르 우승자
--
-- 등록 확인 세 단계(05-pitfalls.md)에서 3번 자리다 — wikidata·gnd·isni·musicbrainz·viaf·lccn
-- 어디로도 artists·external_identifiers 에 걸리는 것이 없고, 이름으로 겹치는 artists 행도 없다.
-- 엔티티 id 는 식별자 집합의 uuid5 다(202608050223 과 같은 규칙). Wikidata 에 isni 가 둘이라 둘 다 넣는다.
-- 한국어 이름은 Wikidata 한국어 라벨을 따랐다.
-- 함께 연주한 지휘자 키릴 콘드라신·모스크바 필하모니는 DB 에 없어 이번에는 크레딧에 넣지 않는다.

INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719');

INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719', 'en', 'canonical', 'Van Cliburn', 'van cliburn', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719' AND existing.locale = 'en' AND existing.name_kind = 'canonical'
);

INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719', 'ko', 'canonical', '밴 클라이번', '밴 클라이번', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719' AND existing.locale = 'ko' AND existing.name_kind = 'canonical'
);

INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719' AS a, 'gnd' AS n, '119145332' AS v UNION ALL SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719' AS a, 'isni' AS n, '0000000084134903' AS v UNION ALL SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719' AS a, 'isni' AS n, '0000000368521542' AS v UNION ALL SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719' AS a, 'lccn' AS n, 'n81132090' AS v UNION ALL SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719' AS a, 'musicbrainz_artist' AS n, '0a8a7571-a0cd-4626-a10a-3dd57e0e559e' AS v UNION ALL SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719' AS a, 'viaf' AS n, '116729067' AS v UNION ALL SELECT '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719' AS a, 'wikidata' AS n, 'Q366355' AS v) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, namespace, external_id FROM external_identifiers) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);

INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id, origin, editor_locked)
SELECT '밴 클라이번', 'Van Cliburn', 'pianist', 'A', '1934', 'United States', '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing WHERE existing.authority_entity_id = '9d90a8fc-7865-5f38-a06b-fa4e8b1b2719');
