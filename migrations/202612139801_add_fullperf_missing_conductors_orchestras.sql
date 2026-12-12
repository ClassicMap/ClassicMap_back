-- 오늘 전곡 시범 묶음에서 「DB 에 없어 크레딧에 안 넣음」으로 남은 지휘자·악단을 추가한다.
--
-- 202608050059 와 같은 방식이다. authority_entities.id 는 강한 식별자를 정렬해 이은
-- 문자열의 uuid5 다. 식별자는 각 Wikidata 항목에 실린 값만 쓴다. 이름만으로
-- MusicBrainz 등을 이어 붙이지 않았다.
--   보레이코의 MBID 3dd06aa7… 은 ee363c51… 로 리다이렉트돼 뺐다.
--   베르그만(Q139009246)은 Wikidata 에 MBID 가 없어 wikidata·gnd·viaf 만 둔다.
--   한경arte필하모닉은 Wikidata 항목이 없어 MusicBrainz 아티스트(d80af41d…, 2015 창단,
--   한국, 공식 사이트 hkphil.com 링크)만으로 만든다.
-- 신포니아 바르소비아는 엔티티 9dde88a3…(seed, 식별자·영어 이름)가 이미 있어 artists 행과
-- 한국어 이름만 붙인다. 엔티티와 식별자는 건드리지 않는다.
--
-- 한국어 이름: 장한나·카스프시크·프랑크푸르트 방송 교향악단은 Wikidata 한국어 라벨을
-- 따랐다. 바르샤바 필은 라벨(「바르샤바 국립 필하모니 관현악단」) 대신 DB 의 다른 악단과
-- 같은 꼴로 적었고, 영어 이름도 영상 설명의 표기(Warsaw Philharmonic Orchestra)를 따랐다.
-- 프라하 필하모니아는 라벨이 「프라하 필하모닉」이라 체코 필과 헷갈려 원어대로 음역했다.
-- 나머지는 음역했다. 악단의 birth_year 는 창단 연도(Wikidata P571)다.
-- 장한나는 지휘 크레딧으로 쓰여 category 를 conductor 로, 다니엘레 폴리니는 Wikidata
-- 직업대로 pianist 로 둔다(크레딧 역할은 따로 conductor).


-- Han-Na Chang (Q323075)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '2281e4c8-dfeb-59f9-8cb8-18016d702904', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '2281e4c8-dfeb-59f9-8cb8-18016d702904'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '2281e4c8-dfeb-59f9-8cb8-18016d702904', 'en', 'canonical', 'Han-Na Chang', 'han-na chang', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '2281e4c8-dfeb-59f9-8cb8-18016d702904' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '2281e4c8-dfeb-59f9-8cb8-18016d702904', 'ko', 'canonical', '장한나', '장한나', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '2281e4c8-dfeb-59f9-8cb8-18016d702904' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '2281e4c8-dfeb-59f9-8cb8-18016d702904' AS a, 'gnd' AS n, '135014514' AS v
    UNION ALL SELECT '2281e4c8-dfeb-59f9-8cb8-18016d702904' AS a, 'isni' AS n, '0000000063111622' AS v
    UNION ALL SELECT '2281e4c8-dfeb-59f9-8cb8-18016d702904' AS a, 'musicbrainz_artist' AS n, 'f0ea5600-2020-4145-9aad-ee559765f782' AS v
    UNION ALL SELECT '2281e4c8-dfeb-59f9-8cb8-18016d702904' AS a, 'viaf' AS n, '71588876' AS v
    UNION ALL SELECT '2281e4c8-dfeb-59f9-8cb8-18016d702904' AS a, 'wikidata' AS n, 'Q323075' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '장한나', 'Han-Na Chang', 'conductor', 'B', '1982', 'South Korea', '2281e4c8-dfeb-59f9-8cb8-18016d702904', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '2281e4c8-dfeb-59f9-8cb8-18016d702904'
);

-- Rune Bergmann (Q139009246)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '44642fc7-5f0a-50b6-ba4d-cd3f96690f23', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '44642fc7-5f0a-50b6-ba4d-cd3f96690f23'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '44642fc7-5f0a-50b6-ba4d-cd3f96690f23', 'en', 'canonical', 'Rune Bergmann', 'rune bergmann', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '44642fc7-5f0a-50b6-ba4d-cd3f96690f23' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '44642fc7-5f0a-50b6-ba4d-cd3f96690f23', 'ko', 'canonical', '루네 베르그만', '루네 베르그만', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '44642fc7-5f0a-50b6-ba4d-cd3f96690f23' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '44642fc7-5f0a-50b6-ba4d-cd3f96690f23' AS a, 'gnd' AS n, '1187167185' AS v
    UNION ALL SELECT '44642fc7-5f0a-50b6-ba4d-cd3f96690f23' AS a, 'viaf' AS n, '430149106004368490123' AS v
    UNION ALL SELECT '44642fc7-5f0a-50b6-ba4d-cd3f96690f23' AS a, 'wikidata' AS n, 'Q139009246' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '루네 베르그만', 'Rune Bergmann', 'conductor', 'B', '1976', 'Norway', '44642fc7-5f0a-50b6-ba4d-cd3f96690f23', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '44642fc7-5f0a-50b6-ba4d-cd3f96690f23'
);

-- Vasily Petrenko (Q2060404)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '7e477254-66b9-549e-ae68-36310ecf8855', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '7e477254-66b9-549e-ae68-36310ecf8855'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '7e477254-66b9-549e-ae68-36310ecf8855', 'en', 'canonical', 'Vasily Petrenko', 'vasily petrenko', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '7e477254-66b9-549e-ae68-36310ecf8855' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '7e477254-66b9-549e-ae68-36310ecf8855', 'ko', 'canonical', '바실리 페트렌코', '바실리 페트렌코', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '7e477254-66b9-549e-ae68-36310ecf8855' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '7e477254-66b9-549e-ae68-36310ecf8855' AS a, 'gnd' AS n, '138379483' AS v
    UNION ALL SELECT '7e477254-66b9-549e-ae68-36310ecf8855' AS a, 'isni' AS n, '0000000121392574' AS v
    UNION ALL SELECT '7e477254-66b9-549e-ae68-36310ecf8855' AS a, 'musicbrainz_artist' AS n, '7de3202f-0e33-4485-a27c-ec1302df73aa' AS v
    UNION ALL SELECT '7e477254-66b9-549e-ae68-36310ecf8855' AS a, 'viaf' AS n, '73653691' AS v
    UNION ALL SELECT '7e477254-66b9-549e-ae68-36310ecf8855' AS a, 'wikidata' AS n, 'Q2060404' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '바실리 페트렌코', 'Vasily Petrenko', 'conductor', 'B', '1976', 'Russia', '7e477254-66b9-549e-ae68-36310ecf8855', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '7e477254-66b9-549e-ae68-36310ecf8855'
);

-- Jakub Hrůša (Q3508805)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '00d23354-ed7c-5582-8065-b7e8506a6df0', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '00d23354-ed7c-5582-8065-b7e8506a6df0'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '00d23354-ed7c-5582-8065-b7e8506a6df0', 'en', 'canonical', 'Jakub Hrůša', 'jakub hrůša', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '00d23354-ed7c-5582-8065-b7e8506a6df0' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '00d23354-ed7c-5582-8065-b7e8506a6df0', 'ko', 'canonical', '야쿠프 흐루샤', '야쿠프 흐루샤', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '00d23354-ed7c-5582-8065-b7e8506a6df0' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '00d23354-ed7c-5582-8065-b7e8506a6df0' AS a, 'gnd' AS n, '133785750' AS v
    UNION ALL SELECT '00d23354-ed7c-5582-8065-b7e8506a6df0' AS a, 'isni' AS n, '0000000107806646' AS v
    UNION ALL SELECT '00d23354-ed7c-5582-8065-b7e8506a6df0' AS a, 'musicbrainz_artist' AS n, '262a8cc5-a5f3-4f32-a45e-cd86668696fc' AS v
    UNION ALL SELECT '00d23354-ed7c-5582-8065-b7e8506a6df0' AS a, 'viaf' AS n, '46230445' AS v
    UNION ALL SELECT '00d23354-ed7c-5582-8065-b7e8506a6df0' AS a, 'wikidata' AS n, 'Q3508805' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '야쿠프 흐루샤', 'Jakub Hrůša', 'conductor', 'B', '1981', 'Czech Republic', '00d23354-ed7c-5582-8065-b7e8506a6df0', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '00d23354-ed7c-5582-8065-b7e8506a6df0'
);

-- Jacek Kaspszyk (Q11345058)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '71d626ce-3caa-543f-bb53-419a5507a89f', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '71d626ce-3caa-543f-bb53-419a5507a89f'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '71d626ce-3caa-543f-bb53-419a5507a89f', 'en', 'canonical', 'Jacek Kaspszyk', 'jacek kaspszyk', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '71d626ce-3caa-543f-bb53-419a5507a89f' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '71d626ce-3caa-543f-bb53-419a5507a89f', 'ko', 'canonical', '야체크 카스프시크', '야체크 카스프시크', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '71d626ce-3caa-543f-bb53-419a5507a89f' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '71d626ce-3caa-543f-bb53-419a5507a89f' AS a, 'gnd' AS n, '134422988' AS v
    UNION ALL SELECT '71d626ce-3caa-543f-bb53-419a5507a89f' AS a, 'isni' AS n, '0000000119532697' AS v
    UNION ALL SELECT '71d626ce-3caa-543f-bb53-419a5507a89f' AS a, 'musicbrainz_artist' AS n, '1dfdd382-adc3-4b70-94c9-a2a1ad8d56fb' AS v
    UNION ALL SELECT '71d626ce-3caa-543f-bb53-419a5507a89f' AS a, 'viaf' AS n, '78151776797418011214' AS v
    UNION ALL SELECT '71d626ce-3caa-543f-bb53-419a5507a89f' AS a, 'wikidata' AS n, 'Q11345058' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '야체크 카스프시크', 'Jacek Kaspszyk', 'conductor', 'B', '1952', 'Poland', '71d626ce-3caa-543f-bb53-419a5507a89f', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '71d626ce-3caa-543f-bb53-419a5507a89f'
);

-- Andrey Boreyko (Q502664)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT 'f9b301cf-2106-5f85-86e4-1bfd275602ca', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = 'f9b301cf-2106-5f85-86e4-1bfd275602ca'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'f9b301cf-2106-5f85-86e4-1bfd275602ca', 'en', 'canonical', 'Andrey Boreyko', 'andrey boreyko', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'f9b301cf-2106-5f85-86e4-1bfd275602ca' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'f9b301cf-2106-5f85-86e4-1bfd275602ca', 'ko', 'canonical', '안드레이 보레이코', '안드레이 보레이코', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'f9b301cf-2106-5f85-86e4-1bfd275602ca' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT 'f9b301cf-2106-5f85-86e4-1bfd275602ca' AS a, 'gnd' AS n, '131966537' AS v
    UNION ALL SELECT 'f9b301cf-2106-5f85-86e4-1bfd275602ca' AS a, 'isni' AS n, '0000000080808931' AS v
    UNION ALL SELECT 'f9b301cf-2106-5f85-86e4-1bfd275602ca' AS a, 'musicbrainz_artist' AS n, 'ee363c51-e13e-45c5-9146-3954e17300f1' AS v
    UNION ALL SELECT 'f9b301cf-2106-5f85-86e4-1bfd275602ca' AS a, 'viaf' AS n, '1159836' AS v
    UNION ALL SELECT 'f9b301cf-2106-5f85-86e4-1bfd275602ca' AS a, 'wikidata' AS n, 'Q502664' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '안드레이 보레이코', 'Andrey Boreyko', 'conductor', 'B', '1957', 'Russia', 'f9b301cf-2106-5f85-86e4-1bfd275602ca', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = 'f9b301cf-2106-5f85-86e4-1bfd275602ca'
);

-- Alain Altinoglu (Q2829513)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d', 'en', 'canonical', 'Alain Altinoglu', 'alain altinoglu', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d', 'ko', 'canonical', '알랭 알티노글루', '알랭 알티노글루', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d' AS a, 'gnd' AS n, '130643696' AS v
    UNION ALL SELECT 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d' AS a, 'isni' AS n, '000000007989430X' AS v
    UNION ALL SELECT 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d' AS a, 'musicbrainz_artist' AS n, '5ef167c1-fa2a-4260-9ed0-2988838b55ad' AS v
    UNION ALL SELECT 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d' AS a, 'viaf' AS n, '32206452' AS v
    UNION ALL SELECT 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d' AS a, 'wikidata' AS n, 'Q2829513' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '알랭 알티노글루', 'Alain Altinoglu', 'conductor', 'B', '1975', 'France', 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = 'ed32c1fd-ef7e-51d9-b0ce-d02be55b394d'
);

-- Daniele Pollini (Q56192469)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT 'f009a32f-967f-501d-abd0-a25f8fe1f47f', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = 'f009a32f-967f-501d-abd0-a25f8fe1f47f'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'f009a32f-967f-501d-abd0-a25f8fe1f47f', 'en', 'canonical', 'Daniele Pollini', 'daniele pollini', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'f009a32f-967f-501d-abd0-a25f8fe1f47f' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'f009a32f-967f-501d-abd0-a25f8fe1f47f', 'ko', 'canonical', '다니엘레 폴리니', '다니엘레 폴리니', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'f009a32f-967f-501d-abd0-a25f8fe1f47f' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT 'f009a32f-967f-501d-abd0-a25f8fe1f47f' AS a, 'gnd' AS n, '139961402' AS v
    UNION ALL SELECT 'f009a32f-967f-501d-abd0-a25f8fe1f47f' AS a, 'isni' AS n, '0000000089602307' AS v
    UNION ALL SELECT 'f009a32f-967f-501d-abd0-a25f8fe1f47f' AS a, 'musicbrainz_artist' AS n, 'cc0daaac-4635-4087-b223-5a6deccdedbc' AS v
    UNION ALL SELECT 'f009a32f-967f-501d-abd0-a25f8fe1f47f' AS a, 'viaf' AS n, '130598241' AS v
    UNION ALL SELECT 'f009a32f-967f-501d-abd0-a25f8fe1f47f' AS a, 'wikidata' AS n, 'Q56192469' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '다니엘레 폴리니', 'Daniele Pollini', 'pianist', 'B', '1978', 'Italy', 'f009a32f-967f-501d-abd0-a25f8fe1f47f', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = 'f009a32f-967f-501d-abd0-a25f8fe1f47f'
);

-- Gabriel Feltz (Q1489190)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '7a213331-00b3-50f5-8f62-fe73faedd453', 'person', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '7a213331-00b3-50f5-8f62-fe73faedd453'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '7a213331-00b3-50f5-8f62-fe73faedd453', 'en', 'canonical', 'Gabriel Feltz', 'gabriel feltz', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '7a213331-00b3-50f5-8f62-fe73faedd453' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '7a213331-00b3-50f5-8f62-fe73faedd453', 'ko', 'canonical', '가브리엘 펠츠', '가브리엘 펠츠', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '7a213331-00b3-50f5-8f62-fe73faedd453' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '7a213331-00b3-50f5-8f62-fe73faedd453' AS a, 'gnd' AS n, '135202442' AS v
    UNION ALL SELECT '7a213331-00b3-50f5-8f62-fe73faedd453' AS a, 'isni' AS n, '0000000067936162' AS v
    UNION ALL SELECT '7a213331-00b3-50f5-8f62-fe73faedd453' AS a, 'musicbrainz_artist' AS n, '27d4fb08-026f-40e9-b01b-0b6c502eb5d1' AS v
    UNION ALL SELECT '7a213331-00b3-50f5-8f62-fe73faedd453' AS a, 'viaf' AS n, '96722075' AS v
    UNION ALL SELECT '7a213331-00b3-50f5-8f62-fe73faedd453' AS a, 'wikidata' AS n, 'Q1489190' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '가브리엘 펠츠', 'Gabriel Feltz', 'conductor', 'B', '1971', 'Germany', '7a213331-00b3-50f5-8f62-fe73faedd453', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '7a213331-00b3-50f5-8f62-fe73faedd453'
);

-- Calgary Philharmonic Orchestra (Q1981398)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT 'aed693c8-d0ed-593f-ac8c-e507490c8902', 'ensemble', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = 'aed693c8-d0ed-593f-ac8c-e507490c8902'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'aed693c8-d0ed-593f-ac8c-e507490c8902', 'en', 'canonical', 'Calgary Philharmonic Orchestra', 'calgary philharmonic orchestra', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'aed693c8-d0ed-593f-ac8c-e507490c8902' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'aed693c8-d0ed-593f-ac8c-e507490c8902', 'ko', 'canonical', '캘거리 필하모닉 오케스트라', '캘거리 필하모닉 오케스트라', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'aed693c8-d0ed-593f-ac8c-e507490c8902' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT 'aed693c8-d0ed-593f-ac8c-e507490c8902' AS a, 'isni' AS n, '000000010340376X' AS v
    UNION ALL SELECT 'aed693c8-d0ed-593f-ac8c-e507490c8902' AS a, 'musicbrainz_artist' AS n, '8e54fed7-5974-4b43-8d02-d9a309a006ed' AS v
    UNION ALL SELECT 'aed693c8-d0ed-593f-ac8c-e507490c8902' AS a, 'viaf' AS n, '154467841' AS v
    UNION ALL SELECT 'aed693c8-d0ed-593f-ac8c-e507490c8902' AS a, 'wikidata' AS n, 'Q1981398' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '캘거리 필하모닉 오케스트라', 'Calgary Philharmonic Orchestra', 'orchestra', 'B', '1955', 'Canada', 'aed693c8-d0ed-593f-ac8c-e507490c8902', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = 'aed693c8-d0ed-593f-ac8c-e507490c8902'
);

-- Prague Philharmonia (Q1042152)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT 'a3fe39a8-9559-5eab-8251-b6040f03ba64', 'ensemble', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = 'a3fe39a8-9559-5eab-8251-b6040f03ba64'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'a3fe39a8-9559-5eab-8251-b6040f03ba64', 'en', 'canonical', 'Prague Philharmonia', 'prague philharmonia', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'a3fe39a8-9559-5eab-8251-b6040f03ba64' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'a3fe39a8-9559-5eab-8251-b6040f03ba64', 'ko', 'canonical', '프라하 필하모니아', '프라하 필하모니아', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'a3fe39a8-9559-5eab-8251-b6040f03ba64' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT 'a3fe39a8-9559-5eab-8251-b6040f03ba64' AS a, 'gnd' AS n, '1248220-1' AS v
    UNION ALL SELECT 'a3fe39a8-9559-5eab-8251-b6040f03ba64' AS a, 'isni' AS n, '0000000087697226' AS v
    UNION ALL SELECT 'a3fe39a8-9559-5eab-8251-b6040f03ba64' AS a, 'musicbrainz_artist' AS n, 'ee5f17c2-2067-4c2d-b2f5-14719d889014' AS v
    UNION ALL SELECT 'a3fe39a8-9559-5eab-8251-b6040f03ba64' AS a, 'viaf' AS n, '127297597' AS v
    UNION ALL SELECT 'a3fe39a8-9559-5eab-8251-b6040f03ba64' AS a, 'viaf' AS n, '132006026' AS v
    UNION ALL SELECT 'a3fe39a8-9559-5eab-8251-b6040f03ba64' AS a, 'wikidata' AS n, 'Q1042152' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '프라하 필하모니아', 'Prague Philharmonia', 'orchestra', 'B', '1994', 'Czech Republic', 'a3fe39a8-9559-5eab-8251-b6040f03ba64', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = 'a3fe39a8-9559-5eab-8251-b6040f03ba64'
);

-- Warsaw Philharmonic Orchestra (Q1154089)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '38c7e5e3-15a9-5994-9c04-c31972a97929', 'ensemble', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '38c7e5e3-15a9-5994-9c04-c31972a97929'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '38c7e5e3-15a9-5994-9c04-c31972a97929', 'en', 'canonical', 'Warsaw Philharmonic Orchestra', 'warsaw philharmonic orchestra', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '38c7e5e3-15a9-5994-9c04-c31972a97929' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '38c7e5e3-15a9-5994-9c04-c31972a97929', 'ko', 'canonical', '바르샤바 국립 필하모닉 오케스트라', '바르샤바 국립 필하모닉 오케스트라', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '38c7e5e3-15a9-5994-9c04-c31972a97929' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '38c7e5e3-15a9-5994-9c04-c31972a97929' AS a, 'gnd' AS n, '1097252-3' AS v
    UNION ALL SELECT '38c7e5e3-15a9-5994-9c04-c31972a97929' AS a, 'isni' AS n, '0000000121095545' AS v
    UNION ALL SELECT '38c7e5e3-15a9-5994-9c04-c31972a97929' AS a, 'musicbrainz_artist' AS n, '093c5e3b-2c96-485c-a345-237a5ed53ac7' AS v
    UNION ALL SELECT '38c7e5e3-15a9-5994-9c04-c31972a97929' AS a, 'viaf' AS n, '243962668' AS v
    UNION ALL SELECT '38c7e5e3-15a9-5994-9c04-c31972a97929' AS a, 'wikidata' AS n, 'Q1154089' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '바르샤바 국립 필하모닉 오케스트라', 'Warsaw Philharmonic Orchestra', 'orchestra', 'B', '1901', 'Poland', '38c7e5e3-15a9-5994-9c04-c31972a97929', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '38c7e5e3-15a9-5994-9c04-c31972a97929'
);

-- Frankfurt Radio Symphony (Q265481)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa', 'ensemble', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '0d0b7992-36f0-5c60-b190-d2143a57fffa'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa', 'en', 'canonical', 'Frankfurt Radio Symphony', 'frankfurt radio symphony', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '0d0b7992-36f0-5c60-b190-d2143a57fffa' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa', 'ko', 'canonical', '프랑크푸르트 방송 교향악단', '프랑크푸르트 방송 교향악단', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '0d0b7992-36f0-5c60-b190-d2143a57fffa' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa' AS a, 'gnd' AS n, '1085212904' AS v
    UNION ALL SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa' AS a, 'gnd' AS n, '1136102752' AS v
    UNION ALL SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa' AS a, 'gnd' AS n, '130976-6' AS v
    UNION ALL SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa' AS a, 'gnd' AS n, '6127247-4' AS v
    UNION ALL SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa' AS a, 'isni' AS n, '000000012185533X' AS v
    UNION ALL SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa' AS a, 'musicbrainz_artist' AS n, '3149fd11-9270-4e77-ab0a-8d71091605da' AS v
    UNION ALL SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa' AS a, 'viaf' AS n, '146989903' AS v
    UNION ALL SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa' AS a, 'viaf' AS n, '151424193' AS v
    UNION ALL SELECT '0d0b7992-36f0-5c60-b190-d2143a57fffa' AS a, 'wikidata' AS n, 'Q265481' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '프랑크푸르트 방송 교향악단', 'Frankfurt Radio Symphony', 'orchestra', 'B', '1929', 'Germany', '0d0b7992-36f0-5c60-b190-d2143a57fffa', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '0d0b7992-36f0-5c60-b190-d2143a57fffa'
);

-- Tonhalle-Orchester Zürich (Q673575)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '64699b48-de14-54b4-9849-0113841fbe2a', 'ensemble', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '64699b48-de14-54b4-9849-0113841fbe2a'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '64699b48-de14-54b4-9849-0113841fbe2a', 'en', 'canonical', 'Tonhalle-Orchester Zürich', 'tonhalle-orchester zürich', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '64699b48-de14-54b4-9849-0113841fbe2a' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '64699b48-de14-54b4-9849-0113841fbe2a', 'ko', 'canonical', '톤할레 오케스트라 취리히', '톤할레 오케스트라 취리히', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '64699b48-de14-54b4-9849-0113841fbe2a' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '64699b48-de14-54b4-9849-0113841fbe2a' AS a, 'gnd' AS n, '1217064-1' AS v
    UNION ALL SELECT '64699b48-de14-54b4-9849-0113841fbe2a' AS a, 'isni' AS n, '0000000121785730' AS v
    UNION ALL SELECT '64699b48-de14-54b4-9849-0113841fbe2a' AS a, 'musicbrainz_artist' AS n, 'f2db600f-dc65-427c-9e81-407fdca1d445' AS v
    UNION ALL SELECT '64699b48-de14-54b4-9849-0113841fbe2a' AS a, 'viaf' AS n, '247592565' AS v
    UNION ALL SELECT '64699b48-de14-54b4-9849-0113841fbe2a' AS a, 'wikidata' AS n, 'Q673575' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '톤할레 오케스트라 취리히', 'Tonhalle-Orchester Zürich', 'orchestra', 'B', '1868', 'Switzerland', '64699b48-de14-54b4-9849-0113841fbe2a', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '64699b48-de14-54b4-9849-0113841fbe2a'
);

-- Orquesta Sinfónica de Galicia (Q3175958)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT '9793489a-af9d-58bb-adb7-b90df06fcecc', 'ensemble', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = '9793489a-af9d-58bb-adb7-b90df06fcecc'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '9793489a-af9d-58bb-adb7-b90df06fcecc', 'en', 'canonical', 'Orquesta Sinfónica de Galicia', 'orquesta sinfónica de galicia', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '9793489a-af9d-58bb-adb7-b90df06fcecc' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '9793489a-af9d-58bb-adb7-b90df06fcecc', 'ko', 'canonical', '갈리시아 교향악단', '갈리시아 교향악단', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '9793489a-af9d-58bb-adb7-b90df06fcecc' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT '9793489a-af9d-58bb-adb7-b90df06fcecc' AS a, 'gnd' AS n, '16042396-X' AS v
    UNION ALL SELECT '9793489a-af9d-58bb-adb7-b90df06fcecc' AS a, 'isni' AS n, '0000000109421600' AS v
    UNION ALL SELECT '9793489a-af9d-58bb-adb7-b90df06fcecc' AS a, 'musicbrainz_artist' AS n, 'b2543284-4438-4c16-a64a-d8ec13402dbc' AS v
    UNION ALL SELECT '9793489a-af9d-58bb-adb7-b90df06fcecc' AS a, 'viaf' AS n, '135063897' AS v
    UNION ALL SELECT '9793489a-af9d-58bb-adb7-b90df06fcecc' AS a, 'wikidata' AS n, 'Q3175958' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '갈리시아 교향악단', 'Orquesta Sinfónica de Galicia', 'orchestra', 'B', '1992', 'Spain', '9793489a-af9d-58bb-adb7-b90df06fcecc', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '9793489a-af9d-58bb-adb7-b90df06fcecc'
);

-- Netherlands Radio Chamber Philharmonic (Q2369632)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab', 'ensemble', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab', 'en', 'canonical', 'Netherlands Radio Chamber Philharmonic', 'netherlands radio chamber philharmonic', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab', 'ko', 'canonical', '네덜란드 방송 체임버 필하모닉', '네덜란드 방송 체임버 필하모닉', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab' AS a, 'gnd' AS n, '10203466-7' AS v
    UNION ALL SELECT 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab' AS a, 'musicbrainz_artist' AS n, '1955d89c-aa4d-4b71-9449-e0d8a551ddec' AS v
    UNION ALL SELECT 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab' AS a, 'viaf' AS n, '123543328' AS v
    UNION ALL SELECT 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab' AS a, 'wikidata' AS n, 'Q2369632' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '네덜란드 방송 체임버 필하모닉', 'Netherlands Radio Chamber Philharmonic', 'orchestra', 'B', '2005', 'Netherlands', 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = 'eb7e8d81-bf79-51b8-a888-6cd5a1c328ab'
);

-- Hankyung arte Philharmonic (musicbrainz d80af41d…)
INSERT INTO authority_entities
    (id, entity_kind, editorial_status, origin, editor_locked)
SELECT 'a0e48cc2-5a88-5931-b82c-60de12e3b45b', 'ensemble', 'IDENTIFIERS_MATCHED', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT id FROM authority_entities) existing WHERE existing.id = 'a0e48cc2-5a88-5931-b82c-60de12e3b45b'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'a0e48cc2-5a88-5931-b82c-60de12e3b45b', 'en', 'canonical', 'Hankyung arte Philharmonic', 'hankyung arte philharmonic', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'a0e48cc2-5a88-5931-b82c-60de12e3b45b' AND existing.locale = 'en'
      AND existing.name_kind = 'canonical'
);
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT 'a0e48cc2-5a88-5931-b82c-60de12e3b45b', 'ko', 'canonical', '한경arte필하모닉', '한경arte필하모닉', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = 'a0e48cc2-5a88-5931-b82c-60de12e3b45b' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO external_identifiers (authority_entity_id, namespace, external_id)
SELECT * FROM (
    SELECT 'a0e48cc2-5a88-5931-b82c-60de12e3b45b' AS a, 'musicbrainz_artist' AS n, 'd80af41d-a16e-4b32-9331-f71845f94a9f' AS v
) incoming
WHERE NOT EXISTS (
    SELECT 1 FROM (
        SELECT authority_entity_id, namespace, external_id FROM external_identifiers
    ) existing
    WHERE existing.authority_entity_id = incoming.a AND existing.namespace = incoming.n
      AND existing.external_id = incoming.v
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '한경arte필하모닉', 'Hankyung arte Philharmonic', 'orchestra', 'B', '2015', 'South Korea', 'a0e48cc2-5a88-5931-b82c-60de12e3b45b', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = 'a0e48cc2-5a88-5931-b82c-60de12e3b45b'
);

-- Sinfonia Varsovia (Q598715): 기존 엔티티에 artists 행과 한국어 이름만
INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred,
     origin, editor_locked)
SELECT '9dde88a3-a8ce-5771-a290-9fc44d984222', 'ko', 'canonical', '신포니아 바르소비아', '신포니아 바르소비아', 1, 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id, locale, name_kind FROM entity_names) existing
    WHERE existing.authority_entity_id = '9dde88a3-a8ce-5771-a290-9fc44d984222' AND existing.locale = 'ko'
      AND existing.name_kind = 'canonical'
);
INSERT INTO artists
    (name, english_name, category, tier, birth_year, nationality, authority_entity_id,
     origin, editor_locked)
SELECT '신포니아 바르소비아', 'Sinfonia Varsovia', 'orchestra', 'B', NULL, 'Poland', '9dde88a3-a8ce-5771-a290-9fc44d984222', 'manual', 1
WHERE NOT EXISTS (
    SELECT 1 FROM (SELECT authority_entity_id FROM artists) existing
    WHERE existing.authority_entity_id = '9dde88a3-a8ce-5771-a290-9fc44d984222'
);
