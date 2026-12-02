# 갈래 손질: 피아졸라·낭독과 음악·진위 의심 (2026-12-03)

12/3 「영화·분류 설계안」의 F7·F8 추천안과 「의심되는 건 숨김」 답을 데이터로 옮긴 기록이에요.
F9(전자 음악 11곡)는 추천대로 '기타'에 두어서 바꾼 것이 없어요.

| 마이그레이션 | 내용 |
|---|---|
| `202612034001_add_melodrama_form` | 성악 형식 `melodrama`(낭독과 음악, 순서 90) |
| `202612034002_fix_piazzolla_genres` | 피아졸라 갈래·제목 184줄, 중복 1줄 숨김 |
| `202612034003_fill_melodrama_genres` | 멜로드라마 15줄 → 낭독과 음악, 「페르세포네」 → 무대, 울만 부분 줄 13줄 숨김 |
| `202612034004_hide_doubtful_attributions` | 진위 의심 5곡 숨김(`unverified`) |

네 파일은 `decide.py` 가 만들어요(손으로 고치지 않아요). 입력은 모두 `src/` 에 있고 네트워크를 쓰지 않아요.
모든 UPDATE 는 id·작곡가·덤프 때의 제목·갈래가 그대로일 때만 바꿔요. 다른 작업이 먼저 고쳤으면 건드리지 않고, 두 번 넣어도 같아요.

## F7 피아졸라

### 왜 기악곡이 「가곡 <…>」·성악이었나

1. MusicBrainz 가 피아졸라 탱고 기악곡 다수를 work type `Song` 으로 적어 두었어요(같은 「Camorra」 세 곡 중 II만 Song, I·III은 유형 없음).
2. 4차 자동 카탈로그(`catalog-wave4-2026-10-12/auto/auto_catalog.py` 의 `Song → 가곡`, 마이그레이션 `202610120054`)가 그 유형으로 제목을 「가곡 <원제>」로 지었어요.
3. 형식 분류(`piece-forms-2026-11-07/classify.py`, `202611072102`)가 제목의 「가곡」(규칙 `song`)이나 MB 유형 `Song`(규칙 `mb-type`, 「무무키」·「Milonga para tres」)으로 `vocal/song` 을 붙였어요.

다시 덮지 않게: 작품 줄은 이미 모두 `editor_locked=1` 이라 시드 로더·자동 카탈로그(잠기지 않은 seed 만 다룸)는 건드리지 않아요.
남은 길은 `classify.py` 를 다시 돌리는 경우라서, `SONG_TYPE_UNRELIABLE = {99}` 로 피아졸라의 MB `Song` 유형을 갈래 근거로 쓰지 않게 막았어요.
고친 줄의 제목에서는 「가곡」을 뗐으니 제목 규칙도 다시 걸리지 않아요.

### 판정 (`decisions.tsv`)

대상은 보이는 작품 중 갈래가 빈 142곡과 성악 84곡(「아베 마리아」 종교곡 1곡은 뺌)이에요. 근거 순서는 이래요.

- **가사가 있다**: MB 언어가 `zxx`(가사 없음)가 아니거나 작사·글 관계가 있으면 노래예요.
- **가사가 없다**: MB 언어가 `zxx` 이고 작사 관계가 없거나, es 위키 「Anexo:Composiciones de Astor Piazzolla」의 「Quinteto」·「Conjunto electrónico」 절에 있거나, 피아졸라·멀리건 연주 음반 「Summit」(1974) 트랙이면 기악곡이에요.
- **편성**: es 위키의 「Música para orquesta」·「Piano」·「Guitarra」 절, MB 설명·악장 녹음 제목.

| 판정 | 줄 | 내용 |
|---|---:|---|
| 성악 → 실내악(그 밖의 실내악) | 57 | 「가곡 <…>」을 떼고 원제로. MB zxx 45, MB 언어가 비어 위키·Summit 근거로 정한 곡 12(「Concierto para quinteto」·「Kicho」·「Summit」 등) |
| 성악 그대로 | 23 | 작사가·가사 언어가 있는 노래(보르헤스·페레르 등) |
| 성악 그대로(판정 보류) | 2 | 「Romanza del duende」(MB zxx 와 페레르 시 낭송곡이라는 기억이 엇갈림), 「Soledad」(근거 없음) |
| 중복 숨김 | 1 | 「가곡 <Homenaje a Lieja>」(1245): 「Hommage à Liège」 이중 협주곡(1526)과 악장 셋이 같아요. 근거는 악장 이름이 같다는 것이에요(MB 에서 1245 의 작품과 1526 의 「other version」 작품은 서로 다른 MBID 라 같은 곡이 작품 셋으로 흩어져 있어요). 협주곡으로 고치고 `duplicate` 로 숨겨요 |
| 빈 갈래 → 실내악 | 109 | 그 밖의 실내악 107(F7 추천: 자기 5중주·8중주로 쓴 탱고), 「Four for Tango」 현악 4중주, 「5개의 소품」 무반주 독주(기타를 위한 Cinco piezas) |
| 빈 갈래 → 성악 | 13 | 노래 12(작사 Pierre Philippe 10·페레르 1, es 위키 「Tango canción」 1), 「El tango」는 보르헤스 시 낭독이라 낭독과 음악 |
| 빈 갈래 → 관현악 | 2 | 「Tangazo」·「Tres movimientos tanguísticos porteños」(es 위키 「Música para orquesta」) |
| 빈 갈래 → 협주곡(독주와 관현악) | 1 | 「Tres tangos」: MB 악장 녹음 제목이 「Tres tangos para bandoneón y orquesta」 |
| 빈 갈래 → 피아노 | 2 | 「Tardecita pampeana」(소품)·「전주곡 1953」(es 위키 「Piano」) |
| 빈 갈래 그대로(판정 보류) | 15 | 노래·영화음악일 수 있는데 근거를 못 찾은 곡(포르투갈어·프랑스어 제목 등, 「Enrico IV」). F10 LLM 확인으로 넘겨요 |

결과(시험 DB, 브랜치 백엔드 `/api/composers/99/catalog`): 보이는 작품 260 → 259, 실내악 8 → 174, 성악 84 → 39(노래 37·낭독과 음악 1·종교곡 1), 관현악 12 → 14, 피아노 7 → 9, 협주곡 3 → 4, '기타' 142 → 15.

따로 본 것(고치지 않음): 「탱고 연습곡」(32899)·「6개의 탱고 연습곡 중 4번」(985)은 MB 가 플루트 독주곡이라고 하는데 피아노/연습곡으로 들어가 있어요.

## F8 낭독과 음악

11/17 `fill.py` 가 「범위 밖: 멜로드라마」로 남긴 29줄이에요.

- 성악/낭독과 음악 15줄: 리스트 5(「Lenore」 등), 그리그 「베르글리오트」, 시벨리우스 8(「스뇌프리드」 등), 울만 「기수 크리스토프 릴케의 사랑과 죽음의 노래」 전곡(24319).
- 무대/그 밖의 무대 음악 1줄: 스트라빈스키 「페르세포네」(무대에 올리는 멜로드라마).
- 숨김 13줄(`duplicate`): 울만 같은 작품의 부분 줄. 전곡 줄이 보일 때만 숨겨요. 부분 줄을 전곡의 곡(`piece_parts`)으로 잇지 않는 까닭은 11/17 대본 대목과 같아요(이으면 곡 줄 링크가 사라짐).
- 피아졸라 「El tango」도 이 형식이에요(F7).

## 진위 의심 숨김

`hidden_reason='unverified'`(지우지 않음, 상세·즐겨찾기는 그대로). 출처가 다른 사람 작품이거나 진짜가 아닐 것이라고 적은 곡만 숨겼어요.
비교 구간·작품 카드·다른 작품의 곡 연결은 다섯 곡 모두 없어요.

| 작품 | 근거 |
|---|---|
| 하이든 미뉴에트 F#장조 Hob. IX:26 (27235) | sv.wikipedia 「Ej av Haydn utan av Kirnberger」(출처 하나뿐) |
| 하이든 피아노 연탄 파르티타 F장조 Hob. XVIIa:2 (27344) | de.wikipedia 「Fehlzuschreibung: Stammt nicht von Haydn」 |
| 하이든 피아노 3중주 4번 F장조 Hob. XV:39 (27282) | sv.wikipedia 「troligen ej autentisk」, en·IMSLP 「arrangement of other works」 |
| 라모 카논 「L'épouse entre deux draps」 RCT 18bis (29345) | fr.wikipedia 「attribué à François Couperin」 |
| 라모 「Les petits marteaux」 RCT 12bis (29338) | en.wikipedia 「has also been attributed to him」 |

`composition-years-2026-12-03/README.md` 의 나머지 항목은 바꾸지 않았어요.

- 하이든 Hob. XXVIIb:47 카논: de 카논 목록·en·IMSLP 에 다 있어요. Henle 전집 번호(1–46) 밖이라는 것만으로는 진위 의심이 아니에요.
- 하이든 Hob. XXIVb:23 아리아: 악보 유실이지 진위 문제가 아니에요.
- 프로코피예프 「About the Catfish」(32776): 연도 칸이 이미 비어 있어요(en 목록의 1957 은 사망 뒤라 넣지 않았음).
- 베르디 「탄툼 에르고 F장조」(29980): en 목록(G장조 1836 과 F장조 따로)과 it 목록(베이스용 F장조)이 F장조 곡이 있다고 해요. 연도는 이미 비어 있어요.
- 쇤베르크 「야곱의 사다리」(34002): 연도가 시기 경계를 넘을 뿐 이상한 값이 아니에요(이미 비어 있음).
- 바흐 BWV 50·헨델 HWV 612·하이든 Hob. IX:16 은 진위 논란이 있지만 출처가 다른 사람 작품이라고 하지 않아요. BWV 50 은 널리 연주돼요.

## 다시 만들기

`seed_pipeline` 에서 `uv run python curation/genre-fixes-2026-12-03/decide.py`.
덤프 쿼리(운영 읽기): 피아졸라 작품 `SELECT id, title, title_en, genre, form_key, work_type, origin, editor_locked, hidden_reason, … FROM pieces WHERE composer_id = 99`,
MBID 는 `piece_identifiers`(namespace `musicbrainz_work`). MB 원문은 `../piece-genre-fill-2026-11-17/fetch_mb.py` 로 받았어요.
