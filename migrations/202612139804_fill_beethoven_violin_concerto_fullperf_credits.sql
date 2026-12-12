-- 베토벤 바이올린 협주곡(81) 전곡 시범 묶음의 빠진 지휘자·악단 크레딧.
-- 묶음(PR #187)은 운영에 적재됐다. 원본이 있어야 줄이 들어간다. 202612139801 이 먼저다.
--
-- 근거(영상 설명 원문):
--   hb0BaqptoLo 힐러리 한 (hr-Sinfonieorchester 공식)
--     "hr-Sinfonieorchester – Frankfurt Radio Symphony ∙ Hilary Hahn, Violine ∙
--     Alain Altinoglu, Dirigent"
--   opQYmwJu6rw 정경화의 악단은 넣지 않는다. KBS교향악단 공식 채널이지만 설명에
--     악단 이름이 없다(출연: 정명훈(지휘), 정경화(바이올린)). 채널 이름은 악단
--     근거로 치지 않는다.


INSERT INTO performance_credits
    (performance_source_id, artist_id, role_code, is_primary, display_order)
SELECT source.id, artist.id, incoming.role_code, 0, incoming.display_order
FROM (
    SELECT 'hb0BaqptoLo' AS video, 'wikidata' AS ns, 'Q2829513' AS ext, 'conductor' AS role_code, 1 AS display_order
    UNION ALL SELECT 'hb0BaqptoLo', 'wikidata', 'Q265481', 'orchestra', 2
) incoming
JOIN performance_sources source ON source.provider_video_id = incoming.video
JOIN external_identifiers identifier
  ON identifier.namespace = incoming.ns AND identifier.external_id = incoming.ext
JOIN artists artist ON artist.authority_entity_id = identifier.authority_entity_id
WHERE EXISTS (
    SELECT 1 FROM performances performance
    WHERE performance.performance_source_id = source.id AND performance.piece_id = 81
)
AND NOT EXISTS (
    SELECT 1 FROM (
        SELECT performance_source_id, artist_id, role_code FROM performance_credits
    ) existing
    WHERE existing.performance_source_id = source.id
      AND existing.artist_id = artist.id
      AND existing.role_code = incoming.role_code
);
