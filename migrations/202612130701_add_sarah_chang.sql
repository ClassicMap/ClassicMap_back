-- 멘델스존 바이올린 협주곡 전체 연주 시범(fullperf-2026-12-13-122)에 필요한 바이올리니스트 한 명을 등록한다.
--
--   장영주 (Sarah Chang, Q230551) · 바이올린 · 1980 · 미국
--
-- 등록 확인 세 단계(05-pitfalls.md)에서 3번 자리다. wikidata 로도, gnd·isni·musicbrainz·viaf·lccn 으로도
-- artists·external_identifiers 에 걸리는 것이 없고, 이름(장영주·Sarah Chang·사라 장)으로 걸리는 artists·entity_names 행도 없어
-- 엔티티부터 만든다. 엔티티 id 는 식별자 집합의 uuid5 다(202610070001 과 같은 규칙).
-- 한국어 이름은 wikidata 한국어 라벨(장영주)을 따랐다. 국적은 wikidata 시민권(미국)을 따랐다.

INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '3ea9a2d3-3118-5a9e-9636-814a3023ca32', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '3ea9a2d3-3118-5a9e-9636-814a3023ca32');

INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '3ea9a2d3-3118-5a9e-9636-814a3023ca32', 'en', 'canonical', 'Sarah Chang', 'sarah chang', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '3ea9a2d3-3118-5a9e-9636-814a3023ca32' AND existing.locale = 'en' AND existing.name_kind = 'canonical'
);

INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '3ea9a2d3-3118-5a9e-9636-814a3023ca32', 'ko', 'canonical', '장영주', '장영주', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '3ea9a2d3-3118-5a9e-9636-814a3023ca32' AND existing.locale = 'ko' AND existing.name_kind = 'canonical'
);

INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (SELECT '3ea9a2d3-3118-5a9e-9636-814a3023ca32' AS a, 'gnd' AS n, '133830705' AS v UNION ALL SELECT '3ea9a2d3-3118-5a9e-9636-814a3023ca32' AS a, 'isni' AS n, '0000000114370465' AS v UNION ALL SELECT '3ea9a2d3-3118-5a9e-9636-814a3023ca32' AS a, 'lccn' AS n, 'no94027103' AS v UNION ALL SELECT '3ea9a2d3-3118-5a9e-9636-814a3023ca32' AS a, 'musicbrainz_artist' AS n, 'f526919e-d371-4ff9-88a2-0055f997be4c' AS v UNION ALL SELECT '3ea9a2d3-3118-5a9e-9636-814a3023ca32' AS a, 'viaf' AS n, '5125462' AS v UNION ALL SELECT '3ea9a2d3-3118-5a9e-9636-814a3023ca32' AS a, 'wikidata' AS n, 'Q230551' AS v) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, namespace, external_id FROM external_identifiers) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);

INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id, origin, editor_locked)
SELECT '장영주', 'Sarah Chang', 'violinist', 'A', '1980', '미국', '3ea9a2d3-3118-5a9e-9636-814a3023ca32', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing WHERE existing.authority_entity_id = '3ea9a2d3-3118-5a9e-9636-814a3023ca32');
