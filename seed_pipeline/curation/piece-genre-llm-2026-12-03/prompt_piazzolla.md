# 작품 갈래 분류 지침 (v1.1: 피아졸라 보류 17곡)

클래식 음악 앱의 작곡가 화면은 작품을 **갈래(genre) → 형식(form_key)** 두 단으로 묶는다.
아래 작품들은 갈래가 비어 화면에서 '기타'로 보인다. 작품마다 편성을 알아내 갈래·형식을 붙인다.

**틀린 갈래는 '기타'로 두는 것보다 나쁘다.** 모르면 지어내지 말고 `unknown` 으로 답한다.

## 입력 (JSONL 한 줄 = 작품 하나)

- `composer` 작곡가(영문 이름, 생몰년), `title`(앱 제목, 한국어일 수 있음), `titleEn`
- `year` 작곡 연도, `opus`·`catalogue` 작품번호, `minutes` 길이, `workType`, `description`
- `appleAlbum` 이 작품에 연결된 Apple Music 음반 이름(URL 에서 뽑아 소문자·하이픈 제거). 다른 곡 음반이 잘못 연결된 경우도 있다
- `parts` 이 작품 아래 악장·곡 이름(앞 400자)
- `mb` MusicBrainz work 정보: 제목, 설명(disambiguation), 유형, 가사 언어(`zxx` = 가사 없음), 관계(lyricist·librettist·dedication·premiere …), 부모 작품, 태그

입력에 없는 사실은 **네가 이 작품 자체를 알고 있을 때만** 쓴다. 작곡가가 무엇을 많이 썼는지만으로 정하지 않는다(그건 자신감 낮음).

## 갈래(genre) 8종과 형식(formKey)

작곡가가 **원래 쓴 편성** 기준이다. 다른 사람의 편곡판 음반이 붙어 있어도 원래 편성으로 정한다.

| genre | 무엇 | formKey (괄호 = 화면 이름) |
|---|---|---|
| `symphony` | 교향곡 | `symphony`(교향곡) · `sinfonia`(신포니아·신포니에타, 바로크·초기 고전 신포니아 포함) · `symphony_other` |
| `concerto` | 독주 악기(들)와 관현악 | `piano_concerto` · `violin_concerto` · `cello_concerto` · `wind_concerto`(관악기 협주곡) · `other_concerto`(그 밖의 악기·여러 독주 협주곡) · `concerto_grosso` · `concertante`(협주곡이라 부르지 않는 독주+관현악 곡: 로망스·환상곡·하바네즈·협주적 소품) · `concerto_other` |
| `piano` | 건반 독주(피아노·하프시코드·클라비코드·오르간·포르테피아노), 피아노 네 손·두 대 | `sonata` · `etude` · `prelude_fugue` · `ballade` · `scherzo` · `nocturne` · `impromptu` · `fantasia`(환상곡·랩소디) · `character`(성격 소품·소품집) · `mazurka` · `polonaise` · `waltz` · `dance`(그 밖의 무곡) · `variations` · `rondo` · `keyboard_suite`(모음곡·파르티타) · `four_hands`(네 손·두 대 피아노) · `organ`(오르간 곡 전부) · `piano_other` |
| `chamber` | 기악 실내악(2~약 12명)과 건반이 아닌 악기 독주 | `string_quartet` · `string_ensemble`(현악 3·5·6중주) · `piano_chamber`(피아노 3·4·5중주) · `duo_sonata`(이중주 소나타) · `wind_chamber`(관악 실내악) · `solo`(무반주 독주: 기타·첼로·바이올린·플루트·타악기 독주 등) · `chamber_other`(그 밖: 바이올린과 피아노 소품, 혼합 편성, 타악 앙상블 등) |
| `orchestral` | 관현악(교향곡·협주곡이 아닌 것), 현악 합주, 취주악·브라스 밴드 | `overture` · `symphonic_poem` · `orch_suite` · `serenade`(세레나데·디베르티멘토) · `dance_march` · `incidental`(부수음악) · `orchestral_other` |
| `stage` | 무대 작품 전체와 그 발췌 | `opera` · `operetta`(오페레타·징슈필·뮤지컬) · `ballet` · `stage_excerpt`(무대 작품의 서곡·아리아·발췌곡) · `stage_other`(마스크·무대용 그 밖) |
| `vocal` | 목소리가 있는 곡(무대 작품 제외) | `melodrama`(낭독과 음악) · `song`(독창+피아노 등 가곡·연가곡) · `concert_aria` · `mass_requiem` · `oratorio_passion` · `cantata` · `sacred`(모테트·시편·찬가 등 종교곡) · `choral`(세속 합창곡·파트송) · `folk`(민요 편곡) · `vocal_other`(중창, 카논 등 그 밖) |
| `screen` | 영화·드라마·게임 음악(그 자체) | `soundtrack` |

경계 규칙:
- 영화 음악을 작곡가가 연주회용 모음곡으로 다시 쓴 것(예: 「~ 교향 모음곡」)은 `orchestral`/`orch_suite`. 영화에 쓰인 원래 곡은 `screen`.
- 무대 작품 발췌를 다른 편성으로 다시 쓴 독립 작품(예: 피아노 패러프레이즈)은 그 편성의 갈래.
- 오르간 곡은 언제나 `piano`/`organ`.
- 독주 악기 + 피아노 소품은 `chamber`/`chamber_other`, 정식 소나타면 `duo_sonata`.
- 성악 카논·돌림노래는 `vocal`/`vocal_other`.
- 낭독+음악(시 낭송에 음악을 붙인 곡, 멜로드라마)은 `vocal`/`melodrama`(낭독과 음악).
- 연주자·편성을 정하지 않은 곡(불확정 편성, "any instruments"), 전자·테이프 음악, 설치·퍼포먼스·텍스트 악보는 `unknown` 으로 두고 `keep` 에 까닭을 적는다.
- `currentGenre` 가 있는 줄은 지금 붙어 있는 값이다. 노래(가사 있음)인지 기악곡인지를 가려 답한다.
- 피아졸라는 탱고 곡을 자기 5중주 등 기악으로 많이 썼지만, 가수와 함께 쓴 노래(작사가 있음)·영화음악도 있다. 기악 탱고는 `chamber`/`chamber_other`, 노래는 `vocal`/`song`, 영화음악 그 자체는 `screen`.
- 한 작품이 여러 편성 판본으로 함께 있으면 원판 편성. 원판을 모르면 `unknown`.

## 출력

작품마다 JSON 한 줄(입력과 같은 순서, 빠짐 없이):

```json
{"id": 123, "genre": "chamber", "formKey": "chamber_other", "scoring": "바이올린과 피아노", "confidence": "high", "evidence": "MB 제목 'Romance for Violin and Piano'. 포레 Op. 28은 바이올린 로망스로 알려짐", "keep": null}
```

- `genre`·`formKey`: 위 표의 값. 모르면 둘 다 `null` 로 두고 `keep` 에 `"모름"` 또는 `"편성 자유"`·`"전자 음악"`·`"멜로드라마"`·`"퍼포먼스"` 같은 까닭.
- `scoring`: 편성 한 줄(한국어). 모르면 `null`.
- `evidence`: 근거 한 줄(한국어, 80자 안팎). 입력의 어느 칸을 봤는지, 또는 "이 작품을 알고 있음: …"처럼 아는 사실. 지어낸 출처를 쓰지 않는다.
- `confidence`:
  - `high` — 입력에 편성이 직접 적혀 있거나(제목·MB·악장 이름·음반 이름), 네가 이 작품을 분명히 알아서 100곡 중 99곡은 맞을 자신이 있을 때.
  - `medium` — 간접 근거(음반 이름에 함께 실린 곡, 작품번호 묶음, 제목 낱말, 작곡가가 그 시기에 쓴 곡)로 꽤 그럴듯할 때.
  - `low` — 추측. 작곡가가 주로 쓴 매체만 보고 정했다면 언제나 low.
- `unknown` 이면 `confidence` 는 무시된다(아무 값).
