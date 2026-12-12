-- 운영에 이미 올라간 전곡 시범 세 묶음(쇼팽 피아노 협주곡 1번 132, 드보르자크 교향곡 9번 197,
-- 드보르자크 첼로 협주곡 198)에 빠졌던 지휘자·악단 크레딧을 채운다.
-- 202612139801 이 먼저다.
--
-- 순서는 협주곡이 독주자(0, primary) → 지휘자(1) → 악단(2), 교향곡이 지휘자(0, primary) →
-- 악단(1)이다. 지휘자가 없는 협주곡의 악단은 기존 꼴대로 1에 둔다.
--
-- 근거는 영상 설명(설명이 비면 공식 채널의 영상 제목) 원문이다. 곡 상식이나 기억으로
-- 채우지 않았다.
--   614oSsDS734 조성진 (Chopin Institute) "Jacek Kaspszyk – dyrygent / conductor
--     Orkiestra Filharmonii Narodowej / Warsaw Philharmonic Orchestra"
--   GI4kddnwrSY 에릭 루 (Chopin Institute) "Jacek Kaspszyk – conductor /
--     Warsaw Philharmonic Orchestra"
--   UcOjKXIR8Iw 브루스 리우 (Chopin Institute) "THE WARSAW PHILHARMONIC SYMPHONY ORCHESTRA
--     … ANDRZEJ BOREYKO dyrygent / conductor"
--   qmhg5v9nk-k 아르헤리치 (Martha Argerich Archive, 팬 채널) "Conductor Jacek Kaspsyk
--     Sunfonia Varsovia Orchestra". 오타가 있어 쇼팽 연구소 음반 NIFCCD 038
--     (2010-08-27 실황, Sinfonia Varsovia · Jacek Kaspszyk)과 대조했다.
--   jOofzffyDSA 오로스코에스트라다 (hr-Sinfonieorchester 공식)
--     "hr-Sinfonieorchester – Frankfurt Radio Symphony"
--   uOmaQSqnPfw 예르비 (DW Classical Music 공식)
--     "Paavo Järvi and the Tonhalle-Orchester Zürich"
--   RPYCKewOv_s 문태국 (GS칼텍스 예울마루 공식, 설명 없음) 제목
--     "첼리스트 문태국, 지휘 최수열, 한경arte필하모닉". 최수열은 Wikidata·MusicBrainz
--     항목이 없어 넣지 않는다. 악단만 넣는다.
--   m1Ry8orGX78 마이스키 (crediatv 공식)
--     "장한나(지휘), 미샤 마이스키(첼로), 디토 오케스트라".
--     디토 오케스트라는 식별자가 없어 넣지 않는다. 지휘자만 넣는다.
--   190faUQ7xJg 요요 마 (Calgary Philharmonic Orchestra 공식) "Conducted by Rune Bergmann
--     … Calgary Philharmonic Orchestra"
--   1-YiERbdGsQ 페란데스 (본인 공식 채널) "with Vasily Petrenko and Israel Philharmonic".
--     이스라엘 필이 지휘자 없이 1에 있어 2로 미루고 페트렌코를 1에 넣는다.
--   -cZhbxnkxaU 모저 (본인 공식 채널) "Jakub Hrůša, Concductor / Prague Philharmonia"


-- 1-YiERbdGsQ 기존 악단을 1에서 2로 미룬다. 지휘자 크레딧을 넣기 전에 돌아야 한다.
UPDATE performance_credits credit
JOIN performance_sources source ON source.id = credit.performance_source_id
JOIN artists artist ON artist.id = credit.artist_id
JOIN external_identifiers identifier
  ON identifier.authority_entity_id = artist.authority_entity_id
 AND identifier.namespace = 'wikidata' AND identifier.external_id = 'Q1062617'
SET credit.display_order = 2
WHERE source.provider_video_id = '1-YiERbdGsQ'
  AND credit.role_code = 'orchestra'
  AND credit.display_order = 1
  AND EXISTS (
      SELECT 1 FROM performances performance
      WHERE performance.performance_source_id = source.id AND performance.piece_id = 198
  )
  AND NOT EXISTS (
      SELECT 1 FROM (SELECT performance_source_id, role_code FROM performance_credits) existing
      WHERE existing.performance_source_id = source.id AND existing.role_code = 'conductor'
  );

-- 작품 132
INSERT INTO performance_credits
    (performance_source_id, artist_id, role_code, is_primary, display_order)
SELECT source.id, artist.id, incoming.role_code, 0, incoming.display_order
FROM (
    SELECT '614oSsDS734' AS video, 'wikidata' AS ns, 'Q11345058' AS ext, 'conductor' AS role_code, 1 AS display_order
    UNION ALL SELECT '614oSsDS734', 'wikidata', 'Q1154089', 'orchestra', 2
    UNION ALL SELECT 'GI4kddnwrSY', 'wikidata', 'Q11345058', 'conductor', 1
    UNION ALL SELECT 'GI4kddnwrSY', 'wikidata', 'Q1154089', 'orchestra', 2
    UNION ALL SELECT 'UcOjKXIR8Iw', 'wikidata', 'Q502664', 'conductor', 1
    UNION ALL SELECT 'UcOjKXIR8Iw', 'wikidata', 'Q1154089', 'orchestra', 2
    UNION ALL SELECT 'qmhg5v9nk-k', 'wikidata', 'Q11345058', 'conductor', 1
    UNION ALL SELECT 'qmhg5v9nk-k', 'wikidata', 'Q598715', 'orchestra', 2
) incoming
JOIN performance_sources source ON source.provider_video_id = incoming.video
JOIN external_identifiers identifier
  ON identifier.namespace = incoming.ns AND identifier.external_id = incoming.ext
JOIN artists artist ON artist.authority_entity_id = identifier.authority_entity_id
WHERE EXISTS (
    SELECT 1 FROM performances performance
    WHERE performance.performance_source_id = source.id AND performance.piece_id = 132
)
AND NOT EXISTS (
    SELECT 1 FROM (
        SELECT performance_source_id, artist_id, role_code FROM performance_credits
    ) existing
    WHERE existing.performance_source_id = source.id
      AND existing.artist_id = artist.id
      AND existing.role_code = incoming.role_code
);

-- 작품 197
INSERT INTO performance_credits
    (performance_source_id, artist_id, role_code, is_primary, display_order)
SELECT source.id, artist.id, incoming.role_code, 0, incoming.display_order
FROM (
    SELECT 'jOofzffyDSA' AS video, 'wikidata' AS ns, 'Q265481' AS ext, 'orchestra' AS role_code, 1 AS display_order
    UNION ALL SELECT 'uOmaQSqnPfw', 'wikidata', 'Q673575', 'orchestra', 1
) incoming
JOIN performance_sources source ON source.provider_video_id = incoming.video
JOIN external_identifiers identifier
  ON identifier.namespace = incoming.ns AND identifier.external_id = incoming.ext
JOIN artists artist ON artist.authority_entity_id = identifier.authority_entity_id
WHERE EXISTS (
    SELECT 1 FROM performances performance
    WHERE performance.performance_source_id = source.id AND performance.piece_id = 197
)
AND NOT EXISTS (
    SELECT 1 FROM (
        SELECT performance_source_id, artist_id, role_code FROM performance_credits
    ) existing
    WHERE existing.performance_source_id = source.id
      AND existing.artist_id = artist.id
      AND existing.role_code = incoming.role_code
);

-- 작품 198
INSERT INTO performance_credits
    (performance_source_id, artist_id, role_code, is_primary, display_order)
SELECT source.id, artist.id, incoming.role_code, 0, incoming.display_order
FROM (
    SELECT 'RPYCKewOv_s' AS video, 'musicbrainz_artist' AS ns, 'd80af41d-a16e-4b32-9331-f71845f94a9f' AS ext, 'orchestra' AS role_code, 1 AS display_order
    UNION ALL SELECT 'm1Ry8orGX78', 'wikidata', 'Q323075', 'conductor', 1
    UNION ALL SELECT '190faUQ7xJg', 'wikidata', 'Q139009246', 'conductor', 1
    UNION ALL SELECT '190faUQ7xJg', 'wikidata', 'Q1981398', 'orchestra', 2
    UNION ALL SELECT '1-YiERbdGsQ', 'wikidata', 'Q2060404', 'conductor', 1
    UNION ALL SELECT '-cZhbxnkxaU', 'wikidata', 'Q3508805', 'conductor', 1
    UNION ALL SELECT '-cZhbxnkxaU', 'wikidata', 'Q1042152', 'orchestra', 2
) incoming
JOIN performance_sources source ON source.provider_video_id = incoming.video
JOIN external_identifiers identifier
  ON identifier.namespace = incoming.ns AND identifier.external_id = incoming.ext
JOIN artists artist ON artist.authority_entity_id = identifier.authority_entity_id
WHERE EXISTS (
    SELECT 1 FROM performances performance
    WHERE performance.performance_source_id = source.id AND performance.piece_id = 198
)
AND NOT EXISTS (
    SELECT 1 FROM (
        SELECT performance_source_id, artist_id, role_code FROM performance_credits
    ) existing
    WHERE existing.performance_source_id = source.id
      AND existing.artist_id = artist.id
      AND existing.role_code = incoming.role_code
);
