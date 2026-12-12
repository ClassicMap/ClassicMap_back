-- 베토벤 교향곡 3번 「영웅」(작품 77) 비교 구간을 악장 순서로 둔다.
-- 공개 구간 목록은 display_order 다음에 구간 안 가장 이른 연주 시작으로 줄을 세운다.
-- 2악장 구간 142 에 남는 카라얀 옛 하이라이트(2악장만 담은 영상, 1초부터)가 1악장 구간보다 앞서 2악장이 먼저 나와서 순서를 직접 적는다.
-- 3·4악장 구간은 #177 후보 적재 뒤에 생기므로 그 뒤에 배포한다. 두 번 돌려도 같다.
UPDATE performance_sectors
SET display_order = CASE sector_key
    WHEN 'mv1-opening' THEN 1
    WHEN 'mv2-marcia-funebre' THEN 2
    WHEN 'mv3-scherzo-opening' THEN 3
    WHEN 'mv4-finale-opening' THEN 4
  END
WHERE piece_id = 77
  AND sector_key IN ('mv1-opening', 'mv2-marcia-funebre', 'mv3-scherzo-opening', 'mv4-finale-opening')
  AND origin = 'seed' AND editor_locked = FALSE;
