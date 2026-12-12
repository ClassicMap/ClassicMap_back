-- 202612139801 에서 넣은 지휘자·악단 가운데 Wikidata P18 사진이 있는 다섯 곳의 얼굴 그림.
-- 원본: seed_pipeline/curation/credits-fullperf-2026-12-12/artist-faces.jsonl (make_sql.py).
-- 202611110102 와 같은 방식이다. image_url 이 비었을 때만 채우고, 출처는 entity_images
-- 'profile' 에 지은이·라이선스(Wikimedia Commons 자유 라이선스)로 남긴다.
-- 연주자 id 는 운영에서 새로 매겨지므로 authority_entity_id 로 찾는다.
-- 한 장씩 눈으로 확인했다. 장한나(주인공이 협연 피아니스트인 사진)·알티노글루(얼굴이 안 보임)·
-- 바르샤바 필·톤할레(1900년대 흑백 사진)는 뺐다. 나머지는 P18 이 없다.


-- Vasily Petrenko (Q2060404)
UPDATE artists SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Vasily_Eduardovich_Petrenko.jpg'
WHERE authority_entity_id = '7e477254-66b9-549e-ae68-36310ecf8855' AND english_name = 'Vasily Petrenko'
  AND (image_url IS NULL OR image_url = '');
INSERT INTO entity_images
    (authority_entity_id, image_kind, source_url, file_url, author, license, license_url,
     credit_line, is_primary, editorial_status)
SELECT entity.authority_entity_id, 'profile', 'https://commons.wikimedia.org/wiki/File:Vasily_Eduardovich_Petrenko.jpg', 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Vasily_Eduardovich_Petrenko.jpg',
    'Brenda Dalle', 'CC BY-SA 3.0', 'https://creativecommons.org/licenses/by-sa/3.0', NULL,
    TRUE, 'PUBLISHED'
FROM artists entity
WHERE entity.authority_entity_id = '7e477254-66b9-549e-ae68-36310ecf8855' AND entity.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Vasily_Eduardovich_Petrenko.jpg'
  AND NOT EXISTS (
      SELECT 1 FROM entity_images existing
      WHERE existing.authority_entity_id = entity.authority_entity_id
        AND existing.file_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Vasily_Eduardovich_Petrenko.jpg'
  );

-- Jakub Hrůša (Q3508805)
UPDATE artists SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ce/Jakub_Hr%C5%AF%C5%A1a.jpg/1280px-Jakub_Hr%C5%AF%C5%A1a.jpg'
WHERE authority_entity_id = '00d23354-ed7c-5582-8065-b7e8506a6df0' AND english_name = 'Jakub Hrůša'
  AND (image_url IS NULL OR image_url = '');
INSERT INTO entity_images
    (authority_entity_id, image_kind, source_url, file_url, author, license, license_url,
     credit_line, is_primary, editorial_status)
SELECT entity.authority_entity_id, 'profile', 'https://commons.wikimedia.org/wiki/File:Jakub_Hr%C5%AF%C5%A1a.jpg', 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ce/Jakub_Hr%C5%AF%C5%A1a.jpg/1280px-Jakub_Hr%C5%AF%C5%A1a.jpg',
    'Ceskafilharmonie', 'CC BY-SA 4.0', 'https://creativecommons.org/licenses/by-sa/4.0', NULL,
    TRUE, 'PUBLISHED'
FROM artists entity
WHERE entity.authority_entity_id = '00d23354-ed7c-5582-8065-b7e8506a6df0' AND entity.image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ce/Jakub_Hr%C5%AF%C5%A1a.jpg/1280px-Jakub_Hr%C5%AF%C5%A1a.jpg'
  AND NOT EXISTS (
      SELECT 1 FROM entity_images existing
      WHERE existing.authority_entity_id = entity.authority_entity_id
        AND existing.file_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ce/Jakub_Hr%C5%AF%C5%A1a.jpg/1280px-Jakub_Hr%C5%AF%C5%A1a.jpg'
  );

-- Frankfurt Radio Symphony (Q265481)
UPDATE artists SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/HR-Sinfonieorchester_%28Frankfurt_Radio_Symphony%29_2013.jpg/1280px-HR-Sinfonieorchester_%28Frankfurt_Radio_Symphony%29_2013.jpg'
WHERE authority_entity_id = '0d0b7992-36f0-5c60-b190-d2143a57fffa' AND english_name = 'Frankfurt Radio Symphony'
  AND (image_url IS NULL OR image_url = '');
INSERT INTO entity_images
    (authority_entity_id, image_kind, source_url, file_url, author, license, license_url,
     credit_line, is_primary, editorial_status)
SELECT entity.authority_entity_id, 'profile', 'https://commons.wikimedia.org/wiki/File:HR-Sinfonieorchester_(Frankfurt_Radio_Symphony)_2013.jpg', 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/HR-Sinfonieorchester_%28Frankfurt_Radio_Symphony%29_2013.jpg/1280px-HR-Sinfonieorchester_%28Frankfurt_Radio_Symphony%29_2013.jpg',
    'Benjamin Knabe', 'CC BY-SA 4.0', 'https://creativecommons.org/licenses/by-sa/4.0', NULL,
    TRUE, 'PUBLISHED'
FROM artists entity
WHERE entity.authority_entity_id = '0d0b7992-36f0-5c60-b190-d2143a57fffa' AND entity.image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/HR-Sinfonieorchester_%28Frankfurt_Radio_Symphony%29_2013.jpg/1280px-HR-Sinfonieorchester_%28Frankfurt_Radio_Symphony%29_2013.jpg'
  AND NOT EXISTS (
      SELECT 1 FROM entity_images existing
      WHERE existing.authority_entity_id = entity.authority_entity_id
        AND existing.file_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/HR-Sinfonieorchester_%28Frankfurt_Radio_Symphony%29_2013.jpg/1280px-HR-Sinfonieorchester_%28Frankfurt_Radio_Symphony%29_2013.jpg'
  );

-- Sinfonia Varsovia (Q598715)
UPDATE artists SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/01/FolleJourn%C3%A9e_SinfoniaVarsovia.jpg/1280px-FolleJourn%C3%A9e_SinfoniaVarsovia.jpg'
WHERE authority_entity_id = '9dde88a3-a8ce-5771-a290-9fc44d984222' AND english_name = 'Sinfonia Varsovia'
  AND (image_url IS NULL OR image_url = '');
INSERT INTO entity_images
    (authority_entity_id, image_kind, source_url, file_url, author, license, license_url,
     credit_line, is_primary, editorial_status)
SELECT entity.authority_entity_id, 'profile', 'https://commons.wikimedia.org/wiki/File:FolleJourn%C3%A9e_SinfoniaVarsovia.jpg', 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/01/FolleJourn%C3%A9e_SinfoniaVarsovia.jpg/1280px-FolleJourn%C3%A9e_SinfoniaVarsovia.jpg',
    'Pymouss', 'CC BY-SA 3.0', 'https://creativecommons.org/licenses/by-sa/3.0', NULL,
    TRUE, 'PUBLISHED'
FROM artists entity
WHERE entity.authority_entity_id = '9dde88a3-a8ce-5771-a290-9fc44d984222' AND entity.image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/01/FolleJourn%C3%A9e_SinfoniaVarsovia.jpg/1280px-FolleJourn%C3%A9e_SinfoniaVarsovia.jpg'
  AND NOT EXISTS (
      SELECT 1 FROM entity_images existing
      WHERE existing.authority_entity_id = entity.authority_entity_id
        AND existing.file_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/01/FolleJourn%C3%A9e_SinfoniaVarsovia.jpg/1280px-FolleJourn%C3%A9e_SinfoniaVarsovia.jpg'
  );

-- Orquesta Sinfónica de Galicia (Q3175958)
UPDATE artists SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/12/Orquestra_Sinf%C3%B3nica_de_Galicia_e_Coro%2C_Ensaio_Trist%C3%A1n_e_Isolda%2C_Palacio_da_%C3%B3pera%2C_A_Coru%C3%B1a_1.JPG/1280px-Orquestra_Sinf%C3%B3nica_de_Galicia_e_Coro%2C_Ensaio_Trist%C3%A1n_e_Isolda%2C_Palacio_da_%C3%B3pera%2C_A_Coru%C3%B1a_1.JPG'
WHERE authority_entity_id = '9793489a-af9d-58bb-adb7-b90df06fcecc' AND english_name = 'Orquesta Sinfónica de Galicia'
  AND (image_url IS NULL OR image_url = '');
INSERT INTO entity_images
    (authority_entity_id, image_kind, source_url, file_url, author, license, license_url,
     credit_line, is_primary, editorial_status)
SELECT entity.authority_entity_id, 'profile', 'https://commons.wikimedia.org/wiki/File:Orquestra_Sinf%C3%B3nica_de_Galicia_e_Coro,_Ensaio_Trist%C3%A1n_e_Isolda,_Palacio_da_%C3%B3pera,_A_Coru%C3%B1a_1.JPG', 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/12/Orquestra_Sinf%C3%B3nica_de_Galicia_e_Coro%2C_Ensaio_Trist%C3%A1n_e_Isolda%2C_Palacio_da_%C3%B3pera%2C_A_Coru%C3%B1a_1.JPG/1280px-Orquestra_Sinf%C3%B3nica_de_Galicia_e_Coro%2C_Ensaio_Trist%C3%A1n_e_Isolda%2C_Palacio_da_%C3%B3pera%2C_A_Coru%C3%B1a_1.JPG',
    'Elisardojm', 'CC BY-SA 3.0', 'https://creativecommons.org/licenses/by-sa/3.0', NULL,
    TRUE, 'PUBLISHED'
FROM artists entity
WHERE entity.authority_entity_id = '9793489a-af9d-58bb-adb7-b90df06fcecc' AND entity.image_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/12/Orquestra_Sinf%C3%B3nica_de_Galicia_e_Coro%2C_Ensaio_Trist%C3%A1n_e_Isolda%2C_Palacio_da_%C3%B3pera%2C_A_Coru%C3%B1a_1.JPG/1280px-Orquestra_Sinf%C3%B3nica_de_Galicia_e_Coro%2C_Ensaio_Trist%C3%A1n_e_Isolda%2C_Palacio_da_%C3%B3pera%2C_A_Coru%C3%B1a_1.JPG'
  AND NOT EXISTS (
      SELECT 1 FROM entity_images existing
      WHERE existing.authority_entity_id = entity.authority_entity_id
        AND existing.file_url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/12/Orquestra_Sinf%C3%B3nica_de_Galicia_e_Coro%2C_Ensaio_Trist%C3%A1n_e_Isolda%2C_Palacio_da_%C3%B3pera%2C_A_Coru%C3%B1a_1.JPG/1280px-Orquestra_Sinf%C3%B3nica_de_Galicia_e_Coro%2C_Ensaio_Trist%C3%A1n_e_Isolda%2C_Palacio_da_%C3%B3pera%2C_A_Coru%C3%B1a_1.JPG'
  );
