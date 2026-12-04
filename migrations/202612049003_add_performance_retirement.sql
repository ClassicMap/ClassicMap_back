-- 연주 퇴역 칸. publish_status = 'RETIRED' 는 이미 CHECK 에 있다.
-- superseded_by_performance_id 는 같은 구간에서 그 자리를 이어받은 새 연주다. 운영·기록용이고 API 로 내보내지 않는다.
-- 행은 retire_performances 적재기가 바꾼다. 연주를 DELETE 하지 않는다(노트·추천 비교가 CASCADE 로 사라짐).
ALTER TABLE performances
    ADD COLUMN superseded_by_performance_id INT NULL,
    ADD COLUMN retired_at TIMESTAMP(6) NULL,
    ADD COLUMN retire_reason VARCHAR(32) NULL,
    ADD CONSTRAINT fk_performances_superseded FOREIGN KEY (superseded_by_performance_id)
        REFERENCES performances(id) ON DELETE SET NULL,
    ADD CONSTRAINT chk_performances_retire_reason CHECK (
        retire_reason IS NULL OR retire_reason IN ('performer_swap', 'source_dead', 'source_replaced')
    );
