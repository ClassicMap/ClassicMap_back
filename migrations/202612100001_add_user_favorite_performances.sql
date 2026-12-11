-- 「이 연주」를 레퍼토리에 담는다. 연주의 정체는 performances 행이 아니라 (작품, 원본 영상)이다.
-- 같은 원본이 여러 구간(악장)에 걸쳐 performances 행이 여럿이고, 구간을 다시 나누면 행 id 가 새로 생긴다.
-- (작품, 원본) 쌍은 source_segments 의 유니크 키와 같은 축이라 구간을 바꿔도 담은 것이 남는다.
-- 담을 때 그 쌍의 공개 연주가 있는지는 서버가 확인한다(FK 만으로는 쌍이 보장되지 않는다).
CREATE TABLE user_favorite_performances (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    piece_id INT NOT NULL,
    performance_source_id BIGINT UNSIGNED NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user_favorite_performances_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_user_favorite_performances_piece
        FOREIGN KEY (piece_id) REFERENCES pieces(id) ON DELETE CASCADE,
    CONSTRAINT fk_user_favorite_performances_source
        FOREIGN KEY (performance_source_id) REFERENCES performance_sources(id) ON DELETE CASCADE,
    UNIQUE KEY uq_user_favorite_performances (user_id, piece_id, performance_source_id),
    INDEX idx_user_favorite_performances_user (user_id, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
