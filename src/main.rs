#[macro_use]
extern crate rocket;

// 아래 모듈 다수는 lib.rs 에도 있어 실행 파일과 라이브러리가 따로 컴파일한다. 라이브러리·적재기·테스트만
// 쓰는 함수가 실행 파일 쪽에서 dead code 로 잡히므로 그 경고는 끈다(실행 파일 전용 kopis 의 예전 동기화 경로 포함).
#[allow(dead_code)]
mod artist;
mod auth;
#[allow(dead_code)]
mod boxoffice;
#[allow(dead_code)]
mod composer;
#[allow(dead_code)]
mod concert;
mod config;
mod db;
#[allow(dead_code)]
mod hall;
mod image_proxy;
#[allow(dead_code)]
mod kopis;
#[allow(dead_code)]
mod logger;
mod performance;
#[allow(dead_code)]
mod performance_sector;
#[allow(dead_code)]
mod piece;
#[allow(dead_code)]
mod recording;
mod search;
mod search_terms;
mod user;
mod venue;

use dotenv::dotenv;
use logger::Logger;
use rocket::http::Method;
use rocket_cors::{AllowedHeaders, AllowedOrigins, CorsOptions};
use ClassicMap_back::{album_link, comparison, screen, taste};

#[launch]
async fn rocket() -> _ {
    dotenv().ok();
    Logger::init();

    Logger::info("SYSTEM", "Starting ClassicMap API Server...");

    let pool = db::create_pool()
        .await
        .expect("Failed to create database pool");

    Logger::success("DATABASE", "Connection pool created");

    // 편성을 아직 매기지 않은 공연을 백그라운드에서 채운다 (출연 아티스트 연결 포함)
    concert::service::ConcertService::spawn_enrichment_backfill(pool.clone());

    // KOPIS 공연장 동기화 스케줄러 시작
    Logger::info("SCHEDULER", "Initializing KOPIS venue sync scheduler...");
    kopis::VenueSyncScheduler::start(pool.clone()).await;

    // KOPIS 공연 동기화 스케줄러 시작 (공연장 동기화 후)
    Logger::info("SCHEDULER", "Initializing KOPIS concert sync scheduler...");
    kopis::ConcertSyncScheduler::start(pool.clone()).await;

    // Apple Music 새 앨범 동기화 (키가 없으면 꺼진다)
    recording::album_sync::AlbumSyncScheduler::start(pool.clone());

    // Clerk 대시보드에서 지워진 계정의 DB 행 정리 (CLERK_SECRET_KEY 가 없으면 꺼진다)
    user::clerk_reconcile::ClerkReconcileScheduler::start(pool.clone());

    Logger::info("SERVER", "Mounting routes...");

    // CORS 설정
    let cors = CorsOptions::default()
        .allowed_origins(AllowedOrigins::all())
        .allowed_methods(
            vec![
                Method::Get,
                Method::Post,
                Method::Put,
                Method::Delete,
                Method::Options,
            ]
            .into_iter()
            .map(From::from)
            .collect(),
        )
        .allowed_headers(AllowedHeaders::all())
        .allow_credentials(true)
        .max_age(Some(3600))
        .to_cors()
        .expect("Failed to create CORS");

    rocket::build()
        .manage(pool)
        .attach(cors)
        .mount("/", routes![config::favicon, config::delete_account])
        .mount(
            "/api",
            routes![
                // Composer routes
                composer::get_composers_with_performances,
                composer::search_composers,
                composer::get_composers,
                composer::get_composer,
                composer::create_composer,
                composer::update_composer,
                composer::delete_composer,
                // Piece routes
                piece::search_pieces,
                piece::get_pieces,
                piece::get_piece,
                piece::get_pieces_by_composer,
                piece::get_composer_catalog,
                piece::get_piece_parts,
                piece::create_piece,
                piece::update_piece,
                piece::delete_piece,
                // Artist routes
                artist::get_artists,
                artist::get_artist,
                artist::get_artist_concerts,
                artist::search_artists,
                artist::create_artist,
                artist::update_artist,
                artist::delete_artist,
                artist::create_artist_award,
                artist::delete_artist_award,
                comparison::get_artist_comparison_performances,
                comparison::get_comparison_genres,
                comparison::get_comparison_pieces,
                comparison::get_piece_comparison_sectors,
                comparison::get_piece_media_alignments,
                comparison::get_sector_comparison_performances,
                // Taste & recommendation routes
                taste::get_my_taste,
                taste::put_my_taste,
                taste::get_onboarding_pieces,
                taste::post_my_listening_events,
                taste::delete_my_listening_events,
                taste::get_my_home_recommendations,
                taste::post_guest_home_recommendations,
                // Screen music (영화 속 클래식) routes
                screen::get_screen_titles,
                screen::search_screen_titles,
                screen::get_screen_title,
                screen::get_piece_screen_cues,
                screen::get_featured_screen_cues,
                screen::get_screen_works,
                screen::get_screen_still_candidates,
                screen::put_screen_cue_still,
                // Concert routes
                concert::get_concerts,
                concert::get_concert,
                concert::get_featured_concerts,
                concert::get_upcoming_concerts,
                concert::search_concerts,
                concert::get_ticket_vendors,
                concert::get_areas,
                concert::get_concert_artists,
                concert::create_concert,
                concert::update_concert,
                concert::delete_concert,
                concert::submit_rating,
                concert::get_user_rating,
                // Boxoffice routes
                boxoffice::api::get_top3,
                // Performance Sector routes
                performance_sector::get_sectors_by_piece,
                performance_sector::get_sector,
                performance_sector::create_sector,
                performance_sector::update_sector,
                performance_sector::delete_sector,
                // Performance routes
                performance::get_performances,
                performance::get_performances_by_sector,
                performance::get_performances_by_piece,
                performance::get_performances_by_artist,
                performance::get_performance,
                performance::create_performance,
                performance::update_performance,
                performance::delete_performance,
                // Recording routes
                recording::get_recordings,
                recording::browse::browse_recordings,
                recording::browse::get_recording_labels,
                recording::browse::get_my_new_recordings,
                recording::get_recordings_by_artist,
                recording::get_recording,
                recording::create_recording,
                recording::update_recording,
                recording::delete_recording,
                // 비교 영상 → 앨범·트랙 연결
                album_link::get_piece_album_links,
                album_link::get_recording_videos,
                album_link::get_admin_album_links,
                album_link::approve_album_link,
                album_link::reject_album_link,
                // User routes
                user::get_users,
                user::get_user,
                user::get_user_by_clerk_id,
                user::get_user_by_email,
                user::update_user,
                user::delete_user,
                user::delete_me,
                user::get_my_ratings,
                user::get_my_favorite_concerts,
                user::add_my_favorite_concert,
                user::delete_my_favorite_concert,
                user::get_my_favorite_artists,
                user::add_my_favorite_artist,
                user::delete_my_favorite_artist,
                user::get_my_favorite_composers,
                user::add_my_favorite_composer,
                user::delete_my_favorite_composer,
                user::get_my_favorite_pieces,
                user::add_my_favorite_piece,
                user::delete_my_favorite_piece,
                user::get_my_favorite_recordings,
                user::add_my_favorite_recording,
                user::delete_my_favorite_recording,
                user::get_my_favorite_performances,
                user::add_my_favorite_performance,
                user::delete_my_favorite_performance,
                user::get_my_profile_visibility,
                user::update_my_profile_visibility,
                user::get_public_profile,
                // Venue routes
                venue::get_venues,
                venue::get_venue,
                venue::create_venue,
                venue::update_venue,
                venue::delete_venue,
                venue::search_venues,
                // Image Proxy routes
                image_proxy::image_proxy,
                image_proxy::warmup_image_cache,
                // KOPIS routes
                kopis::trigger_venue_sync,
            ],
        )
}
