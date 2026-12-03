# 사운드트랙 음반 후속: 겹친 큐·안 곡 제목·스트리밍 링크 (2026-12-03)

#111(`../soundtrack-albums-2026-12-03`)이 글래스·나이먼·킬라르·멀리의 영화 음악 큐를 사운드트랙 음반 41장으로 묶은 뒤 남은 세 가지예요.

| 마이그레이션 | 내용 |
|---|---|
| `202612037002_link_overlapping_soundtrack_cues` | ② 새 음반에 이름만 들어간 트랙 중 같은 MB 작품이 목록 맨 위에 따로 보이던 12곡을 그 트랙 part 에 이어요 |
| `202612037003_rename_soundtrack_album_tracks` | ① 음반 안 곡 488곡 제목을 「<음반> 중 "<곡>"」으로, 바꾸기 전 제목은 별칭으로 |
| `202612037004_fill_soundtrack_album_links` | ③ 음반 작품의 빈 Apple Music·Spotify 링크 |

입력 `src/albums.tsv`(음반 41장)·`src/parts.tsv`(그 part 와 안 곡)는 #111 운영 반영 뒤 운영 읽기 덤프예요. 모든 SQL 은 다시 넣어도 같아요.

## ② 겹친 큐 (`overlaps.tsv`)

#111 은 '기타' 큐만 이었어서, 이미 다른 갈래가 붙은 같은 영화 곡은 새 음반 안에 이름만 들어가고 목록 맨 위에도 남아 두 번 보였어요.
트랙 part_key(`musicbrainz:<work>`)와 같은 MB 작품이 목록 맨 위에 보이는 12곡을 그 part 에 이어요(part 링크가 NULL 이고 그 작품을 아무 part 도 안 가리킬 때만).
갈래·형식은 그대로 둬요(이은 곡은 목록 맨 위에 안 나오니 화면 갈래 수에서 빠져요).

- 나이먼: 「가타카」 Impromptu for 12 Fingers(16550, 「즉흥곡 3번 G♭장조 "s"」로 잘못 지어진 줄), 「리버틴」 Impromptu on an English Court, 「The Cold Room」 The Piano from Hell(트랙 「Macabre Piano」), 「차례로 익사시키기」 Fish Beach(「가곡 <Fish Beach>」)
- 킬라르: 「König der letzten Tage」 Engele - Melodie·Agnus Dei - Clarissas Thema, 「Fantôme avec chauffeur」 Valse des Fantômes, 「From a Far Country」 Piano Solo·Oboe Solo·Theme for Oboe and Orchestra
- 글래스: 「Undertow」 The Family(32828, 「영화음악 <The Family>」로 들어가 있던 손 작품 — 같은 MB 작품이 Undertow 트랙이라 그 안 곡으로), Deel's Song
- #111 보고의 「15곡」 중 나머지: 「왕과 새」 두 곡과 「Candyman」 두 곡은 기존 그릇이라 이름만 넣지 않았고(겹침 없음), 「Theater Music」 한 곡은 묶지 않은 음반이에요. 「Les Regrets」의 「발레를 위한 12개의 소품」 두 곡은 이미 그 작품 안 곡이라 그대로예요.

## ① 안 곡 제목

6차 음반 묶음·#86 「McQueen」과 같은 꼴이에요.

- 한국어 「<음반 제목> 중 "<곡>"」(예: 「영화 <전쟁의 안개> 사운드트랙 중 "Gulf of Tonkin"」, 기존 그릇은 「영화음악 <Dracula> 중 "Renfield"」).
- 영어 「<영화 원제>: <곡>」(예: 「The Fog of War: Gulf of Tonkin」). 영화 원제는 음반 영어 제목에서 「(Original Soundtrack)」·「: Original Motion Picture Soundtrack」 꼬리를 뗀 것이에요.
- 곡 이름은 작품 자기 제목(MB 작품 이름)이에요. 트랙 이름과 작품이 다른 음반이 있어서예요(「The Cold Room」 트랙 「Ghosts of the Past」 = 작품 「Decomposing by the Numbers」). 자기 제목이 우리말로 지은 것(「가곡 <Fish Beach>」·「결혼식 탱고」·「새들의 발레」)이면 트랙 이름을 쓰고, 끝의 「(from …)」는 떼요.
- **가드**: 이 곡들의 잠금은 4·5차 자동 카탈로그가 건 것이라, 덤프 때 제목·영어 제목이 지금도 그대로이고 그 음반 part 가 이 작품을 가리킬 때만 바꿔요(12/3 피아졸라 정리와 같은 방식). 사람이 그사이 고친 제목은 그대로 남아요. 잠금은 그대로예요.
- **검색**: 바꾸기 전 제목(영어 제목이 다르면 그것도)을 `piece_aliases`(`alias_kind='alias'`, 한글이면 `ko`, 아니면 `und`, `origin='manual'`, 잠금, `normalized_value` 는 소문자)에 남겨요. 시험 DB 브랜치 백엔드 `GET /api/pieces/search` 로 「Gulf of Tonkin」·「결혼식 탱고」·「The Piano from Hell」·「Decomposing by the Numbers」가 모두 바뀐 작품으로 나왔어요.
- 「Abandonment」 같은 글래스 무대 음악 음반(#111 에서 묶지 않음) 곡은 대상이 아니에요.

## ③ 스트리밍 링크

음반 작품(`pieces.apple_music_url`·`spotify_url`)의 빈 칸만 채워요. 안 곡 링크는 이번 범위가 아니에요(안 곡 상당수는 #111 전부터 자기 링크가 있어요).

- 후보: MusicBrainz release group 의 모든 release url-rels, iTunes Search(「<작곡가 성> <영화>」·「<영화> soundtrack」) + Lookup, Spotify 웹 플레이어 트랙 검색 + 임베드 페이지.
- **확실한 것만** 골라요(`pick_links.py`): 아티스트나 앨범 이름(「Philip Glass: The Fog of War」)에 작곡가 성, 앨범 이름에 영화 이름(「Candyman: Farewell to the Flesh」는 1편 음반 「The Music of Candyman」이 안 걸리게 부제까지), 편곡·커버·피아노판·싱글이 아님, 우리 음반 곡의 절반 이상(셋 이하면 전부)이 앨범 트랙에 있음. 여럿이면 MB 링크 → 맞는 트랙 수 → 이른 앨범.

| | Apple Music | Spotify |
|---|---:|---:|
| 새 음반 32장 | 22 | 22 |
| 기존 그릇 9곳의 빈 칸 | 0(「The Portrait of a Lady」 못 찾음) | 1(「Visitors」), 「Prospero's Books」 못 찾음 |

못 찾은 새 음반(두 서비스 다): 나이먼 「The Ogre」·「Practical Magic」(여러 작곡가 음반, 나이먼 곡 없음), 킬라르 「진실」(Spotify 는 「Dracula / Death and the Maiden」 모음뿐)·「From a Far Country」, 글래스 「Les Animaux amoureux」·「Roving Mars」·「Les Regrets」·「캔디맨 2」. 한쪽만 찾은 것: Apple 없음 「The Cold Room」·「차례로 익사시키기」, Spotify 없음 「König der letzten Tage」·「Undertow」.
고른 앨범과 근거(맞은 트랙 수, MB/검색)는 `decisions.tsv` 에 있어요.

## 다시 만들기

`seed_pipeline` 에서, 작업 폴더 `W`(커밋하지 않음):

1. `uv run python curation/soundtrack-followups-2026-12-03/build_titles.py ../migrations/202612037002_….sql ../migrations/202612037003_….sql`
2. `CM_FETCH_CACHE=<MB 캐시> uv run python curation/soundtrack-followups-2026-12-03/fetch_links.py $W` — MB url-rels, iTunes Search·Lookup(3.3초 간격), Spotify 임베드.
3. `PLAYWRIGHT_MODULE=<playwright-core> uv run python curation/soundtrack-followups-2026-12-03/fetch_spotify.py $W` — 웹 플레이어 트랙 검색(로그인 없는 헤드리스, 잡은 요청 `captured.json` 은 토큰이 있어 커밋하지 않음).
4. `uv run python curation/soundtrack-followups-2026-12-03/pick_links.py $W ../migrations/202612037004_….sql` → `decisions.tsv`.
5. 시험: `../catalog-wave6-2026-11-10/tools/devdb.sh`·`test_apply.sh`.
