-- 베토벤 피아노 협주곡 5번 「황제」(80) 전곡 시범 묶음의 빠진 지휘자·악단 크레딧.
-- 묶음(PR #185)은 운영에 적재됐다. 원본이 있어야 줄이 들어간다. 202612139801 이 먼저다.
--
-- 근거(영상 설명 원문):
--   yTLOQGF-c1E 마우리치오 폴리니 (SinfonicadeGalicia 공식)
--     "Orquesta Sinfónica de Galicia / Daniele Pollini, director /
--     Maurizio Pollini, piano"
--   Uo3DDA6k_X0 김선욱 (KBS클래식 공식)
--     "#지휘(Conductor) : 가브리엘 펠츠(Gabriel Feltz)".
--     KBS교향악단이 지휘자 없이 1에 있어 2로 미루고 펠츠를 1에 넣는다.
--   oYLyfaRxh9o 피에몬테시 (hr-Sinfonieorchester 공식)
--     "hr-Sinfonieorchester – Frankfurt Radio Symphony … Alain Altinoglu, Dirigent"
--   qP9gE8Enxfo 조성진의 원코리아오케스트라는 식별자가 없어 넣지 않는다.


-- Uo3DDA6k_X0 기존 악단을 1에서 2로 미룬다. 지휘자 크레딧을 넣기 전에 돌아야 한다.
UPDATE performance_credits credit
JOIN performance_sources source ON source.id = credit.performance_source_id
JOIN artists artist ON artist.id = credit.artist_id
JOIN external_identifiers identifier
  ON identifier.authority_entity_id = artist.authority_entity_id
 AND identifier.namespace = 'wikidata' AND identifier.external_id = 'Q489429'
SET credit.display_order = 2
WHERE source.provider_video_id = 'Uo3DDA6k_X0'
  AND credit.role_code = 'orchestra'
  AND credit.display_order = 1
  AND EXISTS (
      SELECT 1 FROM performances performance
      WHERE performance.performance_source_id = source.id AND performance.piece_id = 80
  )
  AND NOT EXISTS (
      SELECT 1 FROM (SELECT performance_source_id, role_code FROM performance_credits) existing
      WHERE existing.performance_source_id = source.id AND existing.role_code = 'conductor'
  );

INSERT INTO performance_credits
    (performance_source_id, artist_id, role_code, is_primary, display_order)
SELECT source.id, artist.id, incoming.role_code, 0, incoming.display_order
FROM (
    SELECT 'yTLOQGF-c1E' AS video, 'wikidata' AS ns, 'Q56192469' AS ext, 'conductor' AS role_code, 1 AS display_order
    UNION ALL SELECT 'yTLOQGF-c1E', 'wikidata', 'Q3175958', 'orchestra', 2
    UNION ALL SELECT 'Uo3DDA6k_X0', 'wikidata', 'Q1489190', 'conductor', 1
    UNION ALL SELECT 'oYLyfaRxh9o', 'wikidata', 'Q2829513', 'conductor', 1
    UNION ALL SELECT 'oYLyfaRxh9o', 'wikidata', 'Q265481', 'orchestra', 2
) incoming
JOIN performance_sources source ON source.provider_video_id = incoming.video
JOIN external_identifiers identifier
  ON identifier.namespace = incoming.ns AND identifier.external_id = incoming.ext
JOIN artists artist ON artist.authority_entity_id = identifier.authority_entity_id
WHERE EXISTS (
    SELECT 1 FROM performances performance
    WHERE performance.performance_source_id = source.id AND performance.piece_id = 80
)
AND NOT EXISTS (
    SELECT 1 FROM (
        SELECT performance_source_id, artist_id, role_code FROM performance_credits
    ) existing
    WHERE existing.performance_source_id = source.id
      AND existing.artist_id = artist.id
      AND existing.role_code = incoming.role_code
);
