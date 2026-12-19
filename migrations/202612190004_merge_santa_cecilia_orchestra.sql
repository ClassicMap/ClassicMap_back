-- 산타 체칠리아 국립 아카데미 관현악단이 두 행(347·680)으로 등록된 것을 680 하나로 합친다.
--
-- 같은 악단인 근거 (이름 말고):
--   347 은 category orchestra·창단 1908·이탈리아이고, 소개 글도 「…오케스트라는 1908년 이탈리아 로마에서
--   창단」이다. 680 은 위키데이터 Q1328398(Orchestra dell'Accademia Nazionale di Santa Cecilia,
--   P31 오케스트라, P571 1908)의 엔티티에 이어져 있고 창단·국적·분류가 같다.
--   ko 위키백과 문서 첫 줄도 「산타 체칠리아 국립 아카데미 관현악단」이다.
--   347 의 이름 「Accademia Nazionale di Santa Cecilia」는 1585년 음악원(Q181410)의 이름이지만,
--   행이 가리키는 것은 악단이다. 연주자 행이라 기관을 가리킬 수 없다.
--   근거 파일: seed_pipeline/curation/artist-facts-fix-2026-12-19/decisions/merge.json
--
-- 680 을 남긴다: 위키데이터 엔티티·Apple Music 아티스트·S 티어·수상 3줄·연주 크레딧 1줄·
-- 음반 참여 25줄이 모두 680 에 있다. 347 쪽은 음반 2줄뿐이고 즐겨찾기는 두 행 모두 0이다.
--
-- 모든 FK(artist_awards·artist_specialties·concert_artists·performance_credits·performances·
-- recording_contributors·recordings·user_favorite_artists)가 ON DELETE CASCADE 라,
-- 347 을 지우기 전에 참조를 모두 680 으로 옮긴다. 같은 내용이 680 에 이미 있으면(유일 키 충돌 또는
-- 같은 수상·같은 공연·같은 즐겨찾기) 680 쪽을 살리고 347 쪽 줄을 지운다.
-- 마지막 DELETE 는 347 을 가리키는 줄이 8개 표 모두에 0개일 때만 돈다(CASCADE 로 지워지는 줄이 없다).
--
-- 다시 넣으면 347 이 없으므로 모든 문장이 0줄을 바꾼다.

-- 1) 680 에 소개 글이 없을 때만 347 의 소개 글을 옮긴다. 사진·커버·공연 수·음반 수는 옮기지 않는다
UPDATE artists survivor
JOIN (
    SELECT id, bio, style, bio_en, style_en FROM artists
    WHERE id = 347 AND english_name = 'Accademia Nazionale di Santa Cecilia'
) duplicate ON duplicate.id = 347
SET survivor.bio = duplicate.bio,
    survivor.style = duplicate.style,
    survivor.bio_en = duplicate.bio_en,
    survivor.style_en = duplicate.style_en
WHERE survivor.id = 680
  AND survivor.authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387'
  AND survivor.bio IS NULL AND survivor.style IS NULL
  AND survivor.bio_en IS NULL AND survivor.style_en IS NULL;

-- 2) 음반 참여: 6178 「Berlioz: Requiem」(2021, RCO Live)의 347 크레딧은 지운다.
--    Apple 앨범 1577799458 표기는 「Chorus of the Accademia Nazionale di Santa Cecilia,
--    Royal Concertgebouw Orchestra, Antonio Pappano & Javier Camarena」라 이 악단(680)이 아니라
--    합창단의 참여다. 680 으로 옮기면 악단 페이지에 사실과 다른 음반이 뜨고, 합창단 행은 따로 없어
--    옮길 곳이 없다(12/19 리드 결정). 합창단 행이 생기면 그때 이 음반(6178)에 다시 붙인다.
DELETE FROM recording_contributors
WHERE id = 8555 AND recording_id = 6178 AND artist_id = 347;

-- 680 에 같은 (음반, 트랙, 역할) 줄이 이미 있으면 347 쪽을 지운다
DELETE FROM recording_contributors
WHERE artist_id = 347
  AND EXISTS (
      SELECT 1 FROM (SELECT recording_id, track_scope_id, role_code FROM recording_contributors
                     WHERE artist_id = 680) kept
      WHERE kept.recording_id = recording_contributors.recording_id
        AND kept.track_scope_id = recording_contributors.track_scope_id
        AND kept.role_code = recording_contributors.role_code
  );

UPDATE recording_contributors SET artist_id = 680
WHERE artist_id = 347
  AND EXISTS (SELECT 1 FROM artists WHERE id = 680
              AND authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387');

-- 3) recordings.artist_id(호환용 칸). 8086 은 6178 과 같은 앨범(UPC·Apple id 같음)의 중복 행이고
--    링크·트랙·참여가 0개다. 202608050011 이 중복 행을 지우지 않기로 했으므로 행은 두되, 앨범 목록이
--    이 칸으로 연주자 이름을 붙이므로 악단(680)이 아니라 6178 의 주 연주자 파파노(286)로 옮긴다
--    (12/19 리드 결정)
UPDATE recordings SET artist_id = 286
WHERE id = 8086 AND artist_id = 347
  AND EXISTS (SELECT 1 FROM (SELECT id, artist_id, upc, apple_music_id FROM recordings) winner
              WHERE winner.id = 6178 AND winner.artist_id = 286
                AND winner.upc = '190296616884' AND winner.apple_music_id = '1577799458')
  AND EXISTS (SELECT 1 FROM artists WHERE id = 286 AND english_name = 'Antonio Pappano');

-- 그 밖의 347 음반은 680 으로 옮긴다
UPDATE recordings SET artist_id = 680
WHERE artist_id = 347
  AND EXISTS (SELECT 1 FROM artists WHERE id = 680
              AND authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387');

-- 4) 연주 크레딧: (연주 원본, 역할)이 680 에 이미 있으면 347 쪽을 지우고 나머지를 옮긴다
DELETE FROM performance_credits
WHERE artist_id = 347
  AND EXISTS (
      SELECT 1 FROM (SELECT performance_source_id, role_code FROM performance_credits
                     WHERE artist_id = 680) kept
      WHERE kept.performance_source_id = performance_credits.performance_source_id
        AND kept.role_code = performance_credits.role_code
  );

UPDATE performance_credits SET artist_id = 680
WHERE artist_id = 347
  AND EXISTS (SELECT 1 FROM artists WHERE id = 680
              AND authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387');

-- 5) performances.artist_id(호환용 칸)는 유일 키가 없어 그대로 옮긴다
UPDATE performances SET artist_id = 680
WHERE artist_id = 347
  AND EXISTS (SELECT 1 FROM artists WHERE id = 680
              AND authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387');

-- 6) 수상: 같은 해·상·부문·순위가 680 에 있으면 347 쪽을 지우고 나머지를 옮긴다
DELETE FROM artist_awards
WHERE artist_id = 347
  AND EXISTS (
      SELECT 1 FROM (SELECT year, award_name, category, ranking FROM artist_awards
                     WHERE artist_id = 680) kept
      WHERE kept.year = artist_awards.year
        AND kept.award_name = artist_awards.award_name
        AND kept.category <=> artist_awards.category
        AND kept.ranking <=> artist_awards.ranking
  );

UPDATE artist_awards SET artist_id = 680
WHERE artist_id = 347
  AND EXISTS (SELECT 1 FROM artists WHERE id = 680
              AND authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387');

-- 7) 공연 출연: 같은 공연·역할이 680 에 있으면 347 쪽을 지우고 나머지를 옮긴다
DELETE FROM concert_artists
WHERE artist_id = 347
  AND EXISTS (
      SELECT 1 FROM (SELECT concert_id, role FROM concert_artists WHERE artist_id = 680) kept
      WHERE kept.concert_id = concert_artists.concert_id
        AND kept.role <=> concert_artists.role
  );

UPDATE concert_artists SET artist_id = 680
WHERE artist_id = 347
  AND EXISTS (SELECT 1 FROM artists WHERE id = 680
              AND authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387');

-- 8) 전문 분야: 같은 값이 680 에 있으면 347 쪽을 지우고 나머지를 옮긴다
DELETE FROM artist_specialties
WHERE artist_id = 347
  AND EXISTS (
      SELECT 1 FROM (SELECT specialty FROM artist_specialties WHERE artist_id = 680) kept
      WHERE kept.specialty <=> artist_specialties.specialty
  );

UPDATE artist_specialties SET artist_id = 680
WHERE artist_id = 347
  AND EXISTS (SELECT 1 FROM artists WHERE id = 680
              AND authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387');

-- 9) 즐겨찾기: 같은 사용자가 680 도 담았으면 347 쪽을 지우고(유일 키 user_id, artist_id) 나머지를 옮긴다
DELETE FROM user_favorite_artists
WHERE artist_id = 347
  AND EXISTS (
      SELECT 1 FROM (SELECT user_id FROM user_favorite_artists WHERE artist_id = 680) kept
      WHERE kept.user_id = user_favorite_artists.user_id
  );

UPDATE user_favorite_artists SET artist_id = 680
WHERE artist_id = 347
  AND EXISTS (SELECT 1 FROM artists WHERE id = 680
              AND authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387');

-- 10) 347 을 가리키는 줄이 하나도 남지 않았을 때만 지운다
DELETE FROM artists
WHERE id = 347
  AND english_name = 'Accademia Nazionale di Santa Cecilia'
  AND EXISTS (
      SELECT 1 FROM (SELECT id, authority_entity_id FROM artists) survivor
      WHERE survivor.id = 680
        AND survivor.authority_entity_id = '029bb6fe-50e3-5417-9932-b1dba6e81387'
  )
  AND NOT EXISTS (SELECT 1 FROM artist_awards WHERE artist_id = 347)
  AND NOT EXISTS (SELECT 1 FROM artist_specialties WHERE artist_id = 347)
  AND NOT EXISTS (SELECT 1 FROM concert_artists WHERE artist_id = 347)
  AND NOT EXISTS (SELECT 1 FROM performance_credits WHERE artist_id = 347)
  AND NOT EXISTS (SELECT 1 FROM performances WHERE artist_id = 347)
  AND NOT EXISTS (SELECT 1 FROM recording_contributors WHERE artist_id = 347)
  AND NOT EXISTS (SELECT 1 FROM recordings WHERE artist_id = 347)
  AND NOT EXISTS (SELECT 1 FROM user_favorite_artists WHERE artist_id = 347);
