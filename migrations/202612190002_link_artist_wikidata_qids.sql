-- QID 가 없던 보이는 연주자 24명 가운데 위키데이터 항목을 확정한 9명을 엔티티에 잇는다(award-qid-fill-2026-12-19).
-- 확정 근거(근거 있는 기존 수상 줄·DB 음반·bio 의 구체 사실과 위키백과 문서 대조)는
-- seed_pipeline/curation/award-qid-fill-2026-12-19/decisions/qid.jsonl 에 있다.
-- 이름만으로 확정한 연주자는 없다. 나머지 15명은 보류(같은 파일에 이유).
-- 엔티티 id 는 식별자 집합의 uuid5(202610110001 과 같은 규칙),
-- 이름은 우리 artists 행 그대로다.

-- Inmo Yang (Q23829586) → artists 192
INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '8f61e850-8fdc-5eca-9f54-20e91f62c0fe', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '8f61e850-8fdc-5eca-9f54-20e91f62c0fe');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '8f61e850-8fdc-5eca-9f54-20e91f62c0fe', 'en', 'canonical', 'Inmo Yang', 'inmo yang', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '8f61e850-8fdc-5eca-9f54-20e91f62c0fe' AND existing.locale = 'en' AND existing.name_kind = 'canonical');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '8f61e850-8fdc-5eca-9f54-20e91f62c0fe', 'ko', 'canonical', '양인모', '양인모', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '8f61e850-8fdc-5eca-9f54-20e91f62c0fe' AND existing.locale = 'ko' AND existing.name_kind = 'canonical');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8f61e850-8fdc-5eca-9f54-20e91f62c0fe', 'musicbrainz_artist', 'd82586bc-031f-4bc4-92e1-e5634015cee8'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'musicbrainz_artist' AND existing.external_id = 'd82586bc-031f-4bc4-92e1-e5634015cee8');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8f61e850-8fdc-5eca-9f54-20e91f62c0fe', 'viaf', '62170343434152340004'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'viaf' AND existing.external_id = '62170343434152340004');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8f61e850-8fdc-5eca-9f54-20e91f62c0fe', 'wikidata', 'Q23829586'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'wikidata' AND existing.external_id = 'Q23829586');
UPDATE artists artist SET artist.authority_entity_id = '8f61e850-8fdc-5eca-9f54-20e91f62c0fe'
WHERE artist.id = 192 AND artist.authority_entity_id IS NULL
  AND artist.english_name = 'Inmo Yang' AND artist.origin = 'manual'
  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked WHERE linked.authority_entity_id = '8f61e850-8fdc-5eca-9f54-20e91f62c0fe');

-- Daejin Kim (Q9298953) → artists 193
INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '8fbc6bb8-216f-54e1-bd98-be2baf641767', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '8fbc6bb8-216f-54e1-bd98-be2baf641767');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '8fbc6bb8-216f-54e1-bd98-be2baf641767', 'en', 'canonical', 'Daejin Kim', 'daejin kim', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '8fbc6bb8-216f-54e1-bd98-be2baf641767' AND existing.locale = 'en' AND existing.name_kind = 'canonical');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '8fbc6bb8-216f-54e1-bd98-be2baf641767', 'ko', 'canonical', '김대진', '김대진', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '8fbc6bb8-216f-54e1-bd98-be2baf641767' AND existing.locale = 'ko' AND existing.name_kind = 'canonical');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8fbc6bb8-216f-54e1-bd98-be2baf641767', 'lccn', 'no2008124718'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'lccn' AND existing.external_id = 'no2008124718');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8fbc6bb8-216f-54e1-bd98-be2baf641767', 'musicbrainz_artist', 'bdb324f2-932a-4fac-912f-10fdcf630f7d'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'musicbrainz_artist' AND existing.external_id = 'bdb324f2-932a-4fac-912f-10fdcf630f7d');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8fbc6bb8-216f-54e1-bd98-be2baf641767', 'viaf', '12127852'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'viaf' AND existing.external_id = '12127852');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8fbc6bb8-216f-54e1-bd98-be2baf641767', 'wikidata', 'Q9298953'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'wikidata' AND existing.external_id = 'Q9298953');
UPDATE artists artist SET artist.authority_entity_id = '8fbc6bb8-216f-54e1-bd98-be2baf641767'
WHERE artist.id = 193 AND artist.authority_entity_id IS NULL
  AND artist.english_name = 'Daejin Kim' AND artist.origin = 'manual'
  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked WHERE linked.authority_entity_id = '8fbc6bb8-216f-54e1-bd98-be2baf641767');

-- Danny Koo (Q113490321) → artists 195
INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT 'b7c192d4-8b16-532a-9133-40c94a9c9264', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = 'b7c192d4-8b16-532a-9133-40c94a9c9264');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT 'b7c192d4-8b16-532a-9133-40c94a9c9264', 'en', 'canonical', 'Danny Koo', 'danny koo', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'b7c192d4-8b16-532a-9133-40c94a9c9264' AND existing.locale = 'en' AND existing.name_kind = 'canonical');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT 'b7c192d4-8b16-532a-9133-40c94a9c9264', 'ko', 'canonical', '대니구', '대니구', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'b7c192d4-8b16-532a-9133-40c94a9c9264' AND existing.locale = 'ko' AND existing.name_kind = 'canonical');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT 'b7c192d4-8b16-532a-9133-40c94a9c9264', 'musicbrainz_artist', '9c4c9205-7beb-47b7-af6a-c291ff5ad656'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'musicbrainz_artist' AND existing.external_id = '9c4c9205-7beb-47b7-af6a-c291ff5ad656');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT 'b7c192d4-8b16-532a-9133-40c94a9c9264', 'wikidata', 'Q113490321'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'wikidata' AND existing.external_id = 'Q113490321');
UPDATE artists artist SET artist.authority_entity_id = 'b7c192d4-8b16-532a-9133-40c94a9c9264'
WHERE artist.id = 195 AND artist.authority_entity_id IS NULL
  AND artist.english_name = 'Danny Koo' AND artist.origin = 'manual'
  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked WHERE linked.authority_entity_id = 'b7c192d4-8b16-532a-9133-40c94a9c9264');

-- Ilya Rashkovskiy (Q1659273) → artists 221
INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '9b222e7d-8cd1-546d-9f06-0efc218c05f4', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '9b222e7d-8cd1-546d-9f06-0efc218c05f4');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '9b222e7d-8cd1-546d-9f06-0efc218c05f4', 'en', 'canonical', 'Ilya Rashkovskiy', 'ilya rashkovskiy', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '9b222e7d-8cd1-546d-9f06-0efc218c05f4' AND existing.locale = 'en' AND existing.name_kind = 'canonical');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '9b222e7d-8cd1-546d-9f06-0efc218c05f4', 'ko', 'canonical', '일리야 라쉬코프스키', '일리야 라쉬코프스키', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '9b222e7d-8cd1-546d-9f06-0efc218c05f4' AND existing.locale = 'ko' AND existing.name_kind = 'canonical');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '9b222e7d-8cd1-546d-9f06-0efc218c05f4', 'isni', '0000000077928123'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'isni' AND existing.external_id = '0000000077928123');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '9b222e7d-8cd1-546d-9f06-0efc218c05f4', 'lccn', 'no2010064436'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'lccn' AND existing.external_id = 'no2010064436');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '9b222e7d-8cd1-546d-9f06-0efc218c05f4', 'musicbrainz_artist', '27905fb3-34b6-45d0-bd3d-6e590c7da635'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'musicbrainz_artist' AND existing.external_id = '27905fb3-34b6-45d0-bd3d-6e590c7da635');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '9b222e7d-8cd1-546d-9f06-0efc218c05f4', 'viaf', '120567377'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'viaf' AND existing.external_id = '120567377');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '9b222e7d-8cd1-546d-9f06-0efc218c05f4', 'wikidata', 'Q1659273'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'wikidata' AND existing.external_id = 'Q1659273');
UPDATE artists artist SET artist.authority_entity_id = '9b222e7d-8cd1-546d-9f06-0efc218c05f4'
WHERE artist.id = 221 AND artist.authority_entity_id IS NULL
  AND artist.english_name = 'Ilya Rashkovskiy' AND artist.origin = 'manual'
  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked WHERE linked.authority_entity_id = '9b222e7d-8cd1-546d-9f06-0efc218c05f4');

-- Kyohei Sorita (Q17160446) → artists 229
INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '07e9d0ab-0033-5048-bee2-97596d785e09', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '07e9d0ab-0033-5048-bee2-97596d785e09');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '07e9d0ab-0033-5048-bee2-97596d785e09', 'en', 'canonical', 'Kyohei Sorita', 'kyohei sorita', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '07e9d0ab-0033-5048-bee2-97596d785e09' AND existing.locale = 'en' AND existing.name_kind = 'canonical');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '07e9d0ab-0033-5048-bee2-97596d785e09', 'ko', 'canonical', '소리타 교헤이', '소리타 교헤이', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '07e9d0ab-0033-5048-bee2-97596d785e09' AND existing.locale = 'ko' AND existing.name_kind = 'canonical');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '07e9d0ab-0033-5048-bee2-97596d785e09', 'isni', '0000000482889009'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'isni' AND existing.external_id = '0000000482889009');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '07e9d0ab-0033-5048-bee2-97596d785e09', 'musicbrainz_artist', '6c0e22e8-e707-4b4b-b3e7-8c4135583aed'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'musicbrainz_artist' AND existing.external_id = '6c0e22e8-e707-4b4b-b3e7-8c4135583aed');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '07e9d0ab-0033-5048-bee2-97596d785e09', 'viaf', '14173969947723392844'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'viaf' AND existing.external_id = '14173969947723392844');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '07e9d0ab-0033-5048-bee2-97596d785e09', 'viaf', '6480151172707039210007'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'viaf' AND existing.external_id = '6480151172707039210007');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '07e9d0ab-0033-5048-bee2-97596d785e09', 'wikidata', 'Q17160446'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'wikidata' AND existing.external_id = 'Q17160446');
UPDATE artists artist SET artist.authority_entity_id = '07e9d0ab-0033-5048-bee2-97596d785e09'
WHERE artist.id = 229 AND artist.authority_entity_id IS NULL
  AND artist.english_name = 'Kyohei Sorita' AND artist.origin = 'manual'
  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked WHERE linked.authority_entity_id = '07e9d0ab-0033-5048-bee2-97596d785e09');

-- Martin García García (Q108915116) → artists 230
INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '1f69fc7d-123e-593b-a3e2-e9296485440e', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '1f69fc7d-123e-593b-a3e2-e9296485440e');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '1f69fc7d-123e-593b-a3e2-e9296485440e', 'en', 'canonical', 'Martin García García', 'martin garcía garcía', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '1f69fc7d-123e-593b-a3e2-e9296485440e' AND existing.locale = 'en' AND existing.name_kind = 'canonical');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '1f69fc7d-123e-593b-a3e2-e9296485440e', 'ko', 'canonical', '마르틴 가르시아', '마르틴 가르시아', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '1f69fc7d-123e-593b-a3e2-e9296485440e' AND existing.locale = 'ko' AND existing.name_kind = 'canonical');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '1f69fc7d-123e-593b-a3e2-e9296485440e', 'musicbrainz_artist', '30e9c1ff-9285-499c-beec-011c1f253901'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'musicbrainz_artist' AND existing.external_id = '30e9c1ff-9285-499c-beec-011c1f253901');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '1f69fc7d-123e-593b-a3e2-e9296485440e', 'wikidata', 'Q108915116'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'wikidata' AND existing.external_id = 'Q108915116');
UPDATE artists artist SET artist.authority_entity_id = '1f69fc7d-123e-593b-a3e2-e9296485440e'
WHERE artist.id = 230 AND artist.authority_entity_id IS NULL
  AND artist.english_name = 'Martin García García' AND artist.origin = 'manual'
  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked WHERE linked.authority_entity_id = '1f69fc7d-123e-593b-a3e2-e9296485440e');

-- Ji-Yoon Lee (Q85984134) → artists 244
INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT 'ad0d8cb3-e8ae-5d26-8987-71cea3e4c8cd', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = 'ad0d8cb3-e8ae-5d26-8987-71cea3e4c8cd');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT 'ad0d8cb3-e8ae-5d26-8987-71cea3e4c8cd', 'en', 'canonical', 'Ji-Yoon Lee', 'ji-yoon lee', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'ad0d8cb3-e8ae-5d26-8987-71cea3e4c8cd' AND existing.locale = 'en' AND existing.name_kind = 'canonical');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT 'ad0d8cb3-e8ae-5d26-8987-71cea3e4c8cd', 'ko', 'canonical', '이지윤', '이지윤', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'ad0d8cb3-e8ae-5d26-8987-71cea3e4c8cd' AND existing.locale = 'ko' AND existing.name_kind = 'canonical');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT 'ad0d8cb3-e8ae-5d26-8987-71cea3e4c8cd', 'wikidata', 'Q85984134'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'wikidata' AND existing.external_id = 'Q85984134');
UPDATE artists artist SET artist.authority_entity_id = 'ad0d8cb3-e8ae-5d26-8987-71cea3e4c8cd'
WHERE artist.id = 244 AND artist.authority_entity_id IS NULL
  AND artist.english_name = 'Ji-Yoon Lee' AND artist.origin = 'manual'
  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked WHERE linked.authority_entity_id = 'ad0d8cb3-e8ae-5d26-8987-71cea3e4c8cd');

-- Maria Agresta (Q16977426) → artists 299
INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '6be82343-a6cc-5e11-8e10-78f9912f3679', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '6be82343-a6cc-5e11-8e10-78f9912f3679');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '6be82343-a6cc-5e11-8e10-78f9912f3679', 'en', 'canonical', 'Maria Agresta', 'maria agresta', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '6be82343-a6cc-5e11-8e10-78f9912f3679' AND existing.locale = 'en' AND existing.name_kind = 'canonical');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '6be82343-a6cc-5e11-8e10-78f9912f3679', 'ko', 'canonical', '마리아 아그레스타', '마리아 아그레스타', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '6be82343-a6cc-5e11-8e10-78f9912f3679' AND existing.locale = 'ko' AND existing.name_kind = 'canonical');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '6be82343-a6cc-5e11-8e10-78f9912f3679', 'gnd', '1020369191'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'gnd' AND existing.external_id = '1020369191');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '6be82343-a6cc-5e11-8e10-78f9912f3679', 'isni', '0000000453080067'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'isni' AND existing.external_id = '0000000453080067');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '6be82343-a6cc-5e11-8e10-78f9912f3679', 'lccn', 'no2012041531'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'lccn' AND existing.external_id = 'no2012041531');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '6be82343-a6cc-5e11-8e10-78f9912f3679', 'musicbrainz_artist', 'eb0b103a-49da-4f1e-8070-1d96d450ec66'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'musicbrainz_artist' AND existing.external_id = 'eb0b103a-49da-4f1e-8070-1d96d450ec66');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '6be82343-a6cc-5e11-8e10-78f9912f3679', 'viaf', '232947655'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'viaf' AND existing.external_id = '232947655');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '6be82343-a6cc-5e11-8e10-78f9912f3679', 'wikidata', 'Q16977426'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'wikidata' AND existing.external_id = 'Q16977426');
UPDATE artists artist SET artist.authority_entity_id = '6be82343-a6cc-5e11-8e10-78f9912f3679'
WHERE artist.id = 299 AND artist.authority_entity_id IS NULL
  AND artist.english_name = 'Maria Agresta' AND artist.origin = 'manual'
  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked WHERE linked.authority_entity_id = '6be82343-a6cc-5e11-8e10-78f9912f3679');

-- Dmitri Masleev (Q20635115) → artists 313
INSERT INTO authority_entities (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '8bb4a829-9394-5cae-9192-4b2fce096f6e', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '8bb4a829-9394-5cae-9192-4b2fce096f6e');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '8bb4a829-9394-5cae-9192-4b2fce096f6e', 'en', 'canonical', 'Dmitri Masleev', 'dmitri masleev', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '8bb4a829-9394-5cae-9192-4b2fce096f6e' AND existing.locale = 'en' AND existing.name_kind = 'canonical');
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '8bb4a829-9394-5cae-9192-4b2fce096f6e', 'ko', 'canonical', '드미트리 마슬레예프', '드미트리 마슬레예프', 1, 'manual', 1
WHERE NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '8bb4a829-9394-5cae-9192-4b2fce096f6e' AND existing.locale = 'ko' AND existing.name_kind = 'canonical');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8bb4a829-9394-5cae-9192-4b2fce096f6e', 'gnd', '1222529831'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'gnd' AND existing.external_id = '1222529831');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8bb4a829-9394-5cae-9192-4b2fce096f6e', 'isni', '000000051351506X'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'isni' AND existing.external_id = '000000051351506X');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8bb4a829-9394-5cae-9192-4b2fce096f6e', 'lccn', 'no2021065481'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'lccn' AND existing.external_id = 'no2021065481');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8bb4a829-9394-5cae-9192-4b2fce096f6e', 'musicbrainz_artist', '7ef9412a-58ea-42e5-9be2-70b1d4c793a4'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'musicbrainz_artist' AND existing.external_id = '7ef9412a-58ea-42e5-9be2-70b1d4c793a4');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8bb4a829-9394-5cae-9192-4b2fce096f6e', 'viaf', '8732160728542110380007'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'viaf' AND existing.external_id = '8732160728542110380007');
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT '8bb4a829-9394-5cae-9192-4b2fce096f6e', 'wikidata', 'Q20635115'
WHERE NOT EXISTS (SELECT 1 FROM (SELECT namespace, external_id FROM external_identifiers) existing
    WHERE existing.namespace = 'wikidata' AND existing.external_id = 'Q20635115');
UPDATE artists artist SET artist.authority_entity_id = '8bb4a829-9394-5cae-9192-4b2fce096f6e'
WHERE artist.id = 313 AND artist.authority_entity_id IS NULL
  AND artist.english_name = 'Dmitri Masleev' AND artist.origin = 'manual'
  AND NOT EXISTS (SELECT 1 FROM (SELECT authority_entity_id FROM artists) linked WHERE linked.authority_entity_id = '8bb4a829-9394-5cae-9192-4b2fce096f6e');
