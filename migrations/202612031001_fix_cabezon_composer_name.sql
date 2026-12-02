-- 작곡가 298 이름 바로잡기: 「Antonio de Cabezahueca」 → 안토니오 데 카베손(Antonio de Cabezón, 1510~1566).
-- 9/14 국제 시드가 Wikidata Q356953 의 영어 라벨을 그대로 받았는데, 그 라벨이 훼손돼 있었다
-- (cabeza hueca = 「빈 머리」). 같은 항목의 es·de·fr 라벨과 MusicBrainz 아티스트
-- d49caaa2-79bd-4591-97f3-4946694f9f45 는 모두 「Antonio de Cabezón」이다.
-- 한국어 이름은 외래어 표기법(스페인어 z → ㅅ)대로 「카베손」, Apple Music Classical 한국 표기
-- 「카베존」은 한국어 별칭으로 남긴다.
-- 시드를 다시 돌려도 훼손된 라벨로 되돌아가지 않게 작곡가 행과 이름 행을 잠근다.

UPDATE composers
SET name = '안토니오 데 카베손',
    full_name = '안토니오 데 카베손',
    english_name = 'Antonio de Cabezón',
    editor_locked = 1
WHERE id = 298
  AND authority_entity_id = '729558f8-8258-51f6-8d25-7026541b12b7'
  AND english_name = 'Antonio de Cabezahueca';

UPDATE entity_names
SET name_value = 'Antonio de Cabezón',
    normalized_value = 'antonio de cabezón',
    editor_locked = 1
WHERE authority_entity_id = '729558f8-8258-51f6-8d25-7026541b12b7'
  AND locale = 'en'
  AND name_kind = 'canonical'
  AND name_value = 'Antonio de Cabezahueca';

INSERT INTO entity_names
    (authority_entity_id, locale, name_kind, name_value, normalized_value, is_preferred, origin, editor_locked)
SELECT '729558f8-8258-51f6-8d25-7026541b12b7', v.locale, v.name_kind, v.name_value, v.normalized_value, v.is_preferred, 'manual', 1
FROM (
    SELECT 'ko' AS locale, 'canonical' AS name_kind, '안토니오 데 카베손' AS name_value, '안토니오 데 카베손' AS normalized_value, 1 AS is_preferred
    UNION ALL SELECT 'ko', 'alias', '안토니오 데 카베존', '안토니오 데 카베존', 0
    UNION ALL SELECT 'ko', 'alias', '카베손', '카베손', 0
) v
WHERE EXISTS (SELECT 1 FROM authority_entities WHERE id = '729558f8-8258-51f6-8d25-7026541b12b7')
  AND NOT EXISTS (
      SELECT 1 FROM entity_names e
      WHERE e.authority_entity_id = '729558f8-8258-51f6-8d25-7026541b12b7'
        AND e.locale = v.locale AND e.name_kind = v.name_kind AND e.normalized_value = v.normalized_value
  );
