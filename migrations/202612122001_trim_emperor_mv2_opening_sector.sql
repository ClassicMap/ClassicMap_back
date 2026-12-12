-- 베토벤 피아노 협주곡 5번 「황제」(작품 80) 전곡 시범.
--
-- 구간 273(mv2-opening)은 「현의 찬가와 피아노 입장」으로 피아노가 들어온 뒤 14초쯤까지 담았다.
-- 구간 349(mv2-piano-entry)는 피아노 첫 음(16마디)부터라 같은 전곡 영상에서 두 구간이 겹치고,
-- 적재기는 한 영상의 겹치는 구간을 받지 않는다(OVERLAPPING_VIDEO_SPAN).
-- 그래서 273 을 현의 찬가(1~15마디)로 줄여 피아노 첫 음 바로 앞에서 끝나게 한다.
-- 옛 값일 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors
SET sector_name = '2악장 Adagio un poco mosso 도입 (현의 찬가)',
    name_ko = '2악장 Adagio un poco mosso 도입 (현의 찬가)',
    name_en = 'II. Adagio un poco mosso, opening (string hymn)',
    measure_end = '15',
    end_cue = '현의 찬가가 여리게 끝나고 피아노가 16마디에서 들어오기 바로 앞',
    target_min_ms = 76000,
    target_max_ms = 103000
WHERE id = 273 AND piece_id = 80
  AND sector_key = 'mv2-opening'
  AND name_ko = '2악장 Adagio un poco mosso 도입 (현의 찬가와 피아노 입장)';
