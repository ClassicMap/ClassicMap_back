-- 생애 시기 정설이 있는 작곡가(periods.tsv)의 빈 작곡 연도를 근거 있는 것만 채운다.
-- 원본: seed_pipeline/curation/composition-years-2026-12-03/
-- (years.tsv 근거, skipped.tsv 뺀 까닭).
-- 범위면 끝 해, c.·이전·논쟁·진위 의심·시기 경계를 넘는 범위는 비워 둔다.
-- 이미 연도가 있으면 건드리지 않는다.
-- 하이든 Hob. XXVIIb:45: https://en.wikipedia.org/wiki/Venanzio_Rauzzini
UPDATE pieces SET composition_year = 1794 WHERE id = 27493 AND composer_id = 16 AND composition_year IS NULL;
-- 하이든 Hob. XXVIIb:46: https://de.wikipedia.org/wiki/Kanons_von_Joseph_Haydn
UPDATE pieces SET composition_year = 1791 WHERE id = 27494 AND composer_id = 16 AND composition_year IS NULL;
-- 베토벤 WoO 210: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1817 WHERE id = 26991 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 211: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1792 WHERE id = 26992 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 212: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1793 WHERE id = 26993 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 213a: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1793 WHERE id = 26994 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 213b: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1793 WHERE id = 26995 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 213c: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1793 WHERE id = 26996 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 213d: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1793 WHERE id = 26997 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 216a: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1801 WHERE id = 27000 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 216b: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1801 WHERE id = 27001 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 217: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1794 WHERE id = 27002 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 219: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1803 WHERE id = 27004 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 223: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1820 WHERE id = 27007 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 224: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1820 WHERE id = 27008 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 225: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1823 WHERE id = 27009 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 226: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1823 WHERE id = 27010 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 228a: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1825 WHERE id = 27012 AND composer_id = 15 AND composition_year IS NULL;
-- 베토벤 WoO 228b: https://de.wikipedia.org/wiki/Liste_der_Werke_Beethovens
UPDATE pieces SET composition_year = 1825 WHERE id = 27013 AND composer_id = 15 AND composition_year IS NULL;
-- 프로코피예프 Op. 87: https://en.wikipedia.org/wiki/List_of_compositions_by_Sergei_Prokofiev
UPDATE pieces SET composition_year = 1944 WHERE id = 11398 AND composer_id = 84 AND composition_year IS NULL;
-- 프로코피예프 Op. 116: https://en.wikipedia.org/wiki/List_of_compositions_by_Sergei_Prokofiev
UPDATE pieces SET composition_year = 1945 WHERE id = 11817 AND composer_id = 84 AND composition_year IS NULL;
