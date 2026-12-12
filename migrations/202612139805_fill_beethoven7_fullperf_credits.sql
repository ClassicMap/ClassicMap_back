-- 베토벤 교향곡 7번(438) 전곡 시범 묶음의 빠진 악단 크레딧.
-- 묶음(PR #189)은 운영에 적재됐다. 원본이 있어야 줄이 들어간다. 202612139801 이 먼저다.
--
-- 근거(영상 설명 원문):
--   fWGCB81TFPQ 오로스코에스트라다 (hr-Sinfonieorchester 공식)
--     "hr-Sinfonieorchester – Frankfurt Radio Symphony ∙
--     Andrés Orozco-Estrada, Dirigent"


INSERT INTO performance_credits
    (performance_source_id, artist_id, role_code, is_primary, display_order)
SELECT source.id, artist.id, incoming.role_code, 0, incoming.display_order
FROM (
    SELECT 'fWGCB81TFPQ' AS video, 'wikidata' AS ns, 'Q265481' AS ext, 'orchestra' AS role_code, 1 AS display_order
) incoming
JOIN performance_sources source ON source.provider_video_id = incoming.video
JOIN external_identifiers identifier
  ON identifier.namespace = incoming.ns AND identifier.external_id = incoming.ext
JOIN artists artist ON artist.authority_entity_id = identifier.authority_entity_id
WHERE EXISTS (
    SELECT 1 FROM performances performance
    WHERE performance.performance_source_id = source.id AND performance.piece_id = 438
)
AND NOT EXISTS (
    SELECT 1 FROM (
        SELECT performance_source_id, artist_id, role_code FROM performance_credits
    ) existing
    WHERE existing.performance_source_id = source.id
      AND existing.artist_id = artist.id
      AND existing.role_code = incoming.role_code
);
