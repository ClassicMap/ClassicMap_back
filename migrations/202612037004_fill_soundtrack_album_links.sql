-- #111 사운드트랙 음반 41장에 Apple Music·Spotify 앨범 링크를 채운다(12/3 후속 ③).
-- 확실한 것만: 아티스트에 작곡가, 앨범 이름에 영화 이름, 편곡·커버·싱글 아님, 우리 음반 곡의 절반 이상(셋 이하면 전부)이 앨범 트랙에 있음.
-- 빈 칸만 채운다. 고른 근거는 seed_pipeline/curation/soundtrack-followups-2026-12-03/decisions.tsv.

-- 영화 <가타카> 사운드트랙: https://music.apple.com/us/album/gattaca-original-motion-picture-soundtrack/1881499601
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/gattaca-original-motion-picture-soundtrack/1881499601'
WHERE piece.id = 34443 AND piece.composer_id = 280 AND piece.apple_music_url IS NULL;

-- 영화 <가타카> 사운드트랙: https://open.spotify.com/album/7EItNYZSLgYqWeYWzHuvHV
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/7EItNYZSLgYqWeYWzHuvHV'
WHERE piece.id = 34443 AND piece.composer_id = 280 AND piece.spotify_url IS NULL;

-- 영화 <리버틴> 사운드트랙: https://music.apple.com/us/album/the-libertine-original-motion-picture-soundtrack/1072786410
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/the-libertine-original-motion-picture-soundtrack/1072786410'
WHERE piece.id = 34444 AND piece.composer_id = 280 AND piece.apple_music_url IS NULL;

-- 영화 <리버틴> 사운드트랙: https://open.spotify.com/album/2zjAGjE6BYFuWQaLEmhPOD
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/2zjAGjE6BYFuWQaLEmhPOD'
WHERE piece.id = 34444 AND piece.composer_id = 280 AND piece.spotify_url IS NULL;

-- 영화 <The Cold Room> 사운드트랙: https://open.spotify.com/album/4xweEZj51dTGVbilOLtwuC
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/4xweEZj51dTGVbilOLtwuC'
WHERE piece.id = 34445 AND piece.composer_id = 280 AND piece.spotify_url IS NULL;

-- 영화 <차례로 익사시키기> 사운드트랙: https://open.spotify.com/album/1xbql7auxb9hh3RESAvY2G
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/1xbql7auxb9hh3RESAvY2G'
WHERE piece.id = 34446 AND piece.composer_id = 280 AND piece.spotify_url IS NULL;

-- The Commissar Vanishes / The Fall of Icarus: https://music.apple.com/us/album/the-commissar-vanishes-the-fall-of-icarus/714816951
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/the-commissar-vanishes-the-fall-of-icarus/714816951'
WHERE piece.id = 34447 AND piece.composer_id = 280 AND piece.apple_music_url IS NULL;

-- The Commissar Vanishes / The Fall of Icarus: https://open.spotify.com/album/4FS0ZfwoSnWlaRTLhR7Vrp
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/4FS0ZfwoSnWlaRTLhR7Vrp'
WHERE piece.id = 34447 AND piece.composer_id = 280 AND piece.spotify_url IS NULL;

-- 영화 <사랑의 슬픔 애수> 사운드트랙: https://music.apple.com/us/album/the-end-of-the-affair-original-motion-picture-soundtrack/298137815
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/the-end-of-the-affair-original-motion-picture-soundtrack/298137815'
WHERE piece.id = 34450 AND piece.composer_id = 280 AND piece.apple_music_url IS NULL;

-- 영화 <사랑의 슬픔 애수> 사운드트랙: https://open.spotify.com/album/1JOSD4nozO8SYzbNGWHEAh
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/1JOSD4nozO8SYzbNGWHEAh'
WHERE piece.id = 34450 AND piece.composer_id = 280 AND piece.spotify_url IS NULL;

-- 영화 <동물원> 사운드트랙: https://music.apple.com/us/album/a-zed-and-two-noughts-original-music-from-the/714830998
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/a-zed-and-two-noughts-original-music-from-the/714830998'
WHERE piece.id = 34449 AND piece.composer_id = 280 AND piece.apple_music_url IS NULL;

-- 영화 <동물원> 사운드트랙: https://open.spotify.com/album/1OpHbQGLIS9FWRL7xTciOv
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/1OpHbQGLIS9FWRL7xTciOv'
WHERE piece.id = 34449 AND piece.composer_id = 280 AND piece.spotify_url IS NULL;

-- 영화 <나인스 게이트> 사운드트랙: https://music.apple.com/us/album/the-ninth-gate/1833250998
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/the-ninth-gate/1833250998'
WHERE piece.id = 34452 AND piece.composer_id = 290 AND piece.apple_music_url IS NULL;

-- 영화 <나인스 게이트> 사운드트랙: https://open.spotify.com/album/2QPWt05E32BBBCYb3Z4Nyl
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/2QPWt05E32BBBCYb3Z4Nyl'
WHERE piece.id = 34452 AND piece.composer_id = 290 AND piece.spotify_url IS NULL;

-- 영화 <König der letzten Tage> 사운드트랙: https://music.apple.com/us/album/kino-klassik-besondere-filmmusik-k%C3%B6nig-der-letzten/314321335
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/kino-klassik-besondere-filmmusik-k%C3%B6nig-der-letzten/314321335'
WHERE piece.id = 34453 AND piece.composer_id = 290 AND piece.apple_music_url IS NULL;

-- 영화 <Fantôme avec chauffeur> 사운드트랙: https://music.apple.com/us/album/fant%C3%B4me-avec-chauffeur-bande-originale-du-film-de/1658196673
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/fant%C3%B4me-avec-chauffeur-bande-originale-du-film-de/1658196673'
WHERE piece.id = 34454 AND piece.composer_id = 290 AND piece.apple_music_url IS NULL;

-- 영화 <Fantôme avec chauffeur> 사운드트랙: https://open.spotify.com/album/0utzMnc9KlZgMqXEBETHrG
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/0utzMnc9KlZgMqXEBETHrG'
WHERE piece.id = 34454 AND piece.composer_id = 290 AND piece.spotify_url IS NULL;

-- 영화 <Il sole nero> 사운드트랙: https://music.apple.com/us/album/il-sole-nero/624213543
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/il-sole-nero/624213543'
WHERE piece.id = 34456 AND piece.composer_id = 290 AND piece.apple_music_url IS NULL;

-- 영화 <Il sole nero> 사운드트랙: https://open.spotify.com/album/1kSMfmRu3oCS3TmWKct73M
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/1kSMfmRu3oCS3TmWKct73M'
WHERE piece.id = 34456 AND piece.composer_id = 290 AND piece.spotify_url IS NULL;

-- 드라마 <파친코> 시즌 1 사운드트랙: https://music.apple.com/us/album/pachinko-season-1-apple-tv-original-series-soundtrack/1615904216
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/pachinko-season-1-apple-tv-original-series-soundtrack/1615904216'
WHERE piece.id = 34458 AND piece.composer_id = 293 AND piece.apple_music_url IS NULL;

-- 드라마 <파친코> 시즌 1 사운드트랙: https://open.spotify.com/album/0IEUf0XBgZGcWJwkwn2i6d
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/0IEUf0XBgZGcWJwkwn2i6d'
WHERE piece.id = 34458 AND piece.composer_id = 293 AND piece.spotify_url IS NULL;

-- Howards End: Original Series Soundtrack: https://music.apple.com/us/album/howards-end-original-soundtrack-album/1497635866
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/howards-end-original-soundtrack-album/1497635866'
WHERE piece.id = 34459 AND piece.composer_id = 293 AND piece.apple_music_url IS NULL;

-- Howards End: Original Series Soundtrack: https://open.spotify.com/album/5HIM8WFRflY1VIAT3A6bCc
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/5HIM8WFRflY1VIAT3A6bCc'
WHERE piece.id = 34459 AND piece.composer_id = 293 AND piece.spotify_url IS NULL;

-- 영화 <Gift of Fire> 사운드트랙: https://music.apple.com/us/album/gift-of-fire/1862160214
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/gift-of-fire/1862160214'
WHERE piece.id = 34460 AND piece.composer_id = 293 AND piece.apple_music_url IS NULL;

-- 영화 <Gift of Fire> 사운드트랙: https://open.spotify.com/album/57qNqvKkbXCmIqs1WpHgER
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/57qNqvKkbXCmIqs1WpHgER'
WHERE piece.id = 34460 AND piece.composer_id = 293 AND piece.spotify_url IS NULL;

-- 영화 <더 리더: 책 읽어주는 남자> 사운드트랙: https://music.apple.com/us/album/the-reader-original-motion-picture-score/298147978
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/the-reader-original-motion-picture-score/298147978'
WHERE piece.id = 34461 AND piece.composer_id = 293 AND piece.apple_music_url IS NULL;

-- 영화 <더 리더: 책 읽어주는 남자> 사운드트랙: https://open.spotify.com/album/1Omc7xctriygE3eZS7msYB
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/1Omc7xctriygE3eZS7msYB'
WHERE piece.id = 34461 AND piece.composer_id = 293 AND piece.spotify_url IS NULL;

-- 영화 <Joshua> 사운드트랙: https://music.apple.com/us/album/joshua-original-motion-picture-score/1553345227
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/joshua-original-motion-picture-score/1553345227'
WHERE piece.id = 34462 AND piece.composer_id = 293 AND piece.apple_music_url IS NULL;

-- 영화 <Joshua> 사운드트랙: https://open.spotify.com/album/4VHRo050ty8DRzOZE1mT6V
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/4VHRo050ty8DRzOZE1mT6V'
WHERE piece.id = 34462 AND piece.composer_id = 293 AND piece.spotify_url IS NULL;

-- 영화 <킬 유어 달링> 사운드트랙: https://music.apple.com/us/album/kill-your-darlings-original-motion-picture-soundtrack/1443643193
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/kill-your-darlings-original-motion-picture-soundtrack/1443643193'
WHERE piece.id = 34463 AND piece.composer_id = 293 AND piece.apple_music_url IS NULL;

-- 영화 <킬 유어 달링> 사운드트랙: https://open.spotify.com/album/0JSXHS8ZBhvz7mECkd6PXO
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/0JSXHS8ZBhvz7mECkd6PXO'
WHERE piece.id = 34463 AND piece.composer_id = 293 AND piece.spotify_url IS NULL;

-- 영화 <전쟁의 안개> 사운드트랙: https://music.apple.com/us/album/philip-glass-the-fog-of-war-soundtrack-from/41949394
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/philip-glass-the-fog-of-war-soundtrack-from/41949394'
WHERE piece.id = 34464 AND piece.composer_id = 93 AND piece.apple_music_url IS NULL;

-- 영화 <전쟁의 안개> 사운드트랙: https://open.spotify.com/album/4IyzdblblFLBgR3B4OISsE
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/4IyzdblblFLBgR3B4OISsE'
WHERE piece.id = 34464 AND piece.composer_id = 93 AND piece.spotify_url IS NULL;

-- 영화 <노트 온 스캔들> 사운드트랙: https://music.apple.com/us/album/notes-on-a-scandal-original-motion-picture-soundtrack/1509084570
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/notes-on-a-scandal-original-motion-picture-soundtrack/1509084570'
WHERE piece.id = 34465 AND piece.composer_id = 93 AND piece.apple_music_url IS NULL;

-- 영화 <노트 온 스캔들> 사운드트랙: https://open.spotify.com/album/5ncAuRqCBvL9m94F30FTEc
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/5ncAuRqCBvL9m94F30FTEc'
WHERE piece.id = 34465 AND piece.composer_id = 93 AND piece.spotify_url IS NULL;

-- 영화 <Jenipapo> 사운드트랙: https://music.apple.com/us/album/jenipapo-from-the-philip-glass-recording-archive-vol-iii/276611329
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/jenipapo-from-the-philip-glass-recording-archive-vol-iii/276611329'
WHERE piece.id = 34466 AND piece.composer_id = 93 AND piece.apple_music_url IS NULL;

-- 영화 <Jenipapo> 사운드트랙: https://open.spotify.com/album/3mZ7QQIIyivfFylMvQgYle
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/3mZ7QQIIyivfFylMvQgYle'
WHERE piece.id = 34466 AND piece.composer_id = 93 AND piece.spotify_url IS NULL;

-- 영화 <비밀요원> 사운드트랙: https://music.apple.com/us/album/philip-glass-the-secret-agent/323150556
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/philip-glass-the-secret-agent/323150556'
WHERE piece.id = 34467 AND piece.composer_id = 93 AND piece.apple_music_url IS NULL;

-- 영화 <비밀요원> 사운드트랙: https://open.spotify.com/album/4ybEJTW7MTjFhej34mGmep
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/4ybEJTW7MTjFhej34mGmep'
WHERE piece.id = 34467 AND piece.composer_id = 93 AND piece.spotify_url IS NULL;

-- 영화 <카산드라 드림> 사운드트랙: https://music.apple.com/us/album/cassandras-dream-original-motion-picture-score/269695801
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/cassandras-dream-original-motion-picture-score/269695801'
WHERE piece.id = 34470 AND piece.composer_id = 93 AND piece.apple_music_url IS NULL;

-- 영화 <카산드라 드림> 사운드트랙: https://open.spotify.com/album/3GUzBG6UHtyeD2scTOGGaV
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/3GUzBG6UHtyeD2scTOGGaV'
WHERE piece.id = 34470 AND piece.composer_id = 93 AND piece.spotify_url IS NULL;

-- 영화 <Undertow> 사운드트랙: https://music.apple.com/us/album/the-music-of-undertow-soundtrack-from-the-motion-picture/41957571
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/the-music-of-undertow-soundtrack-from-the-motion-picture/41957571'
WHERE piece.id = 34471 AND piece.composer_id = 93 AND piece.apple_music_url IS NULL;

-- 영화 <North Star> 사운드트랙: https://music.apple.com/us/album/glass-north-star/714706479
UPDATE pieces piece SET piece.apple_music_url = 'https://music.apple.com/us/album/glass-north-star/714706479'
WHERE piece.id = 34472 AND piece.composer_id = 93 AND piece.apple_music_url IS NULL;

-- 영화 <North Star> 사운드트랙: https://open.spotify.com/album/2y8YmD2RHd4wzlVy7tnJ6A
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/2y8YmD2RHd4wzlVy7tnJ6A'
WHERE piece.id = 34472 AND piece.composer_id = 93 AND piece.spotify_url IS NULL;

-- 영화음악 <Visitors>: https://open.spotify.com/album/2e4oYB0maz6XnfM4kxvFZW
UPDATE pieces piece SET piece.spotify_url = 'https://open.spotify.com/album/2e4oYB0maz6XnfM4kxvFZW'
WHERE piece.id = 9443 AND piece.composer_id = 93 AND piece.spotify_url IS NULL;
