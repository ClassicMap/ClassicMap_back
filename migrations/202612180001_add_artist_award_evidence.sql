-- 수상 기록의 근거를 남길 칸을 추가한다(기존 칸은 그대로).
-- evidence_url: 수상을 확인한 문서(위키백과 고정 판 oldid 링크, 공식 발표 등).
-- verified_at: 그 근거로 확인한 날.
-- 자료: seed_pipeline/curation/award-audit-2026-12-17/REPORT.md

ALTER TABLE artist_awards
    ADD COLUMN evidence_url VARCHAR(500) NULL COMMENT '수상 근거 URL',
    ADD COLUMN verified_at DATE NULL COMMENT '근거로 확인한 날';
