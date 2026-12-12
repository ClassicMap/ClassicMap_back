-- 베토벤 교향곡 3번 「영웅」(77) 전곡 시범 묶음의 빠진 악단 크레딧.
-- 묶음(fullperf-2026-12-12-77, PR #177)이 운영에 적재된 뒤에 migrations/ 로 옮겨
-- 머지한다.
-- 그 전에 머지하면 원본이 없어 0줄로 끝나고 다시 돌지 않는다. 202612139801 이 먼저다.
--
-- 근거(영상 설명 원문):
--   kwRVR-TmKYw 헤레베허 (AVROTROS Klassiek 공식) "door de Radio Kamer Filharmonie
--     o.l.v. Philippe Herreweghe. Opgenomen/recorded: 20 februari 2011".
--     2005~2013 의 Netherlands Radio Chamber Philharmonic(Q2369632)이다.
--   RkP33esCi5g 번스타인 영상은 설명에 악단이 없어 넣지 않는다.


INSERT INTO performance_credits
    (performance_source_id, artist_id, role_code, is_primary, display_order)
SELECT source.id, artist.id, incoming.role_code, 0, incoming.display_order
FROM (
    SELECT 'kwRVR-TmKYw' AS video, 'wikidata' AS ns, 'Q2369632' AS ext, 'orchestra' AS role_code, 1 AS display_order
) incoming
JOIN performance_sources source ON source.provider_video_id = incoming.video
JOIN external_identifiers identifier
  ON identifier.namespace = incoming.ns AND identifier.external_id = incoming.ext
JOIN artists artist ON artist.authority_entity_id = identifier.authority_entity_id
WHERE EXISTS (
    SELECT 1 FROM performances performance
    WHERE performance.performance_source_id = source.id AND performance.piece_id = 77
)
AND NOT EXISTS (
    SELECT 1 FROM (
        SELECT performance_source_id, artist_id, role_code FROM performance_credits
    ) existing
    WHERE existing.performance_source_id = source.id
      AND existing.artist_id = artist.id
      AND existing.role_code = incoming.role_code
);
