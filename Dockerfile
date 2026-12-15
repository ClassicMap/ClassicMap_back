# Build stage
# 런타임(debian:bookworm-slim, glibc 2.36)과 같은 배포판에서 빌드한다. 태그 없는 rust:1.89 는 trixie
# (glibc 2.41)라서, audit_clip_storage 가 GLIBC_2.39 심볼에 묶여
# 런타임에서 뜨지 못했다(2026-12-04).
FROM rust:1.89-bookworm as builder

# Set working directory
WORKDIR /app

# Copy Cargo files for dependency caching
COPY Cargo.toml Cargo.lock ./

# Create dummy main.rs for dependency cache
RUN mkdir src && echo "fn main() {}" > src/main.rs

# Build dependencies only
RUN cargo build --release && rm -rf src

# Copy source code
COPY src ./src
COPY migrations ./migrations
COPY build.rs ./
COPY Rocket.toml ./
COPY static ./static

# Build the application
RUN cargo build --release

# Runtime stage
FROM debian:bookworm-slim

# Install runtime dependencies
RUN apt-get update && apt-get install -y \
    ca-certificates \
    libssl3 \
    && rm -rf /var/lib/apt/lists/*

# Create app user
RUN useradd -r -s /bin/false appuser

# Set working directory
WORKDIR /app

# Copy the binary (���� �̸� �״��!)
COPY --from=builder /app/target/release/ClassicMap_back /app/ClassicMap_back
COPY --from=builder /app/target/release/load_clip_assets /app/load_clip_assets
COPY --from=builder /app/target/release/load_comparison_candidates /app/load_comparison_candidates
COPY --from=builder /app/target/release/load_global_seed /app/load_global_seed
COPY --from=builder /app/target/release/link_legacy_authorities /app/link_legacy_authorities
COPY --from=builder /app/target/release/prepare_legacy_authority_bootstrap /app/prepare_legacy_authority_bootstrap
COPY --from=builder /app/target/release/approve_seed_run /app/approve_seed_run
COPY --from=builder /app/target/release/build_clip_bundle /app/build_clip_bundle
COPY --from=builder /app/target/release/load_loudness_profiles /app/load_loudness_profiles
COPY --from=builder /app/target/release/load_clip_alignments /app/load_clip_alignments
COPY --from=builder /app/target/release/load_listening_notes /app/load_listening_notes
COPY --from=builder /app/target/release/load_piece_reco_features /app/load_piece_reco_features
COPY --from=builder /app/target/release/load_screen_music /app/load_screen_music
COPY --from=builder /app/target/release/refresh_screen_images /app/refresh_screen_images
COPY --from=builder /app/target/release/audit_clip_storage /app/audit_clip_storage
COPY --from=builder /app/target/release/load_media_files /app/load_media_files
COPY --from=builder /app/target/release/load_source_segments /app/load_source_segments
COPY --from=builder /app/target/release/retire_performances /app/retire_performances
COPY --from=builder /app/target/release/load_piece_notation /app/load_piece_notation
COPY --from=builder /app/target/release/load_media_alignments /app/load_media_alignments
COPY --from=builder /app/target/release/load_assembled_sources /app/load_assembled_sources
COPY --from=builder /app/target/release/load_media_work_alignments /app/load_media_work_alignments
COPY --from=builder /app/target/release/fetch_album_link_catalog /app/fetch_album_link_catalog
COPY --from=builder /app/target/release/load_album_links /app/load_album_links

# 시드 배치를 클러스터 안에서 발행하는 데 필요한 것. 후보·음량 곡선·정렬 지도·듣기 노트·추천 속성·영화 속 클래식·원본 파일·원본 구간·퇴역 목록·조성 박자·전곡 정렬 지도·이어 붙인 원본·작품 단위 정렬 지도·영상 앨범 연결 JSONL 만 넣는다 —
# 검수 보고서와 클립 번들은 기록이지 실행에 쓰지 않는다.
COPY scripts/seed_publish.sh /app/seed_publish.sh
COPY seed_pipeline/curation /tmp/curation
RUN mkdir -p /app/seed \
    && cd /tmp/curation \
    && for dir in */; do \
         for file in candidates.jsonl loudness-profiles.jsonl alignment-maps.jsonl notes.jsonl features.jsonl titles.jsonl media-files.jsonl segments.jsonl retire.jsonl notation.jsonl media-alignments.jsonl assembled-sources.jsonl work-alignments.jsonl links.jsonl; do \
           if [ -f "$dir/$file" ]; then \
             mkdir -p "/app/seed/${dir%/}"; \
             cp "$dir/$file" "/app/seed/${dir%/}/$file"; \
           fi; \
         done; \
       done \
    && rm -rf /tmp/curation \
    && chmod +x /app/seed_publish.sh

# Copy configuration files
COPY --from=builder /app/Rocket.toml ./Rocket.toml

# Create cache directory
RUN mkdir -p /app/cache/images /var/cache/classicmap-video-clips

# Change ownership to app user
RUN chown -R appuser:appuser /app /var/cache/classicmap-video-clips

USER appuser

# Expose port
EXPOSE 1037

# Run the application (���� �̸� �״��!)
CMD ["./ClassicMap_back"]
