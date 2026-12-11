# 작품 조성·악장 조성과 박자 (2026-12-10)

비교 화면 오선지 머리에 조표·박자표를 그릴 값이에요. 마이그레이션 `202612100601` 이 표(`piece_tonalities`·`piece_part_notations`)를 만들고,
`load_piece_notation --input notation.jsonl` 이 값을 넣어요.

## 규칙

- 제목 파싱·곡 상식으로 채우지 않아요. 값마다 출처 URL(`*Source`)과 그 출처에서 읽은 문구(`*Evidence`)가 있어요.
  출처가 없거나 하나로 안 정해지면 null 이고 까닭(`nullReason`·`tonalityNullReason`·`meterNullReason`)을 적어요. 화면은 음자리표만 그려요.
- 작품 조성 출처 순서: Wikidata P826 → IMSLP 작품 페이지 Key 칸(또는 곡 목록의 `{{K|x}}`) → 위키백과 문장·표·분류(조 분류가 하나뿐일 때).
  오페라·모음곡·곡집처럼 조 하나로 안 정해지는 작품, 출처끼리 다르거나 판본마다 다른 작품은 null 이에요.
- Wikidata 항목은 운영 `piece_identifiers` 의 MusicBrainz 작품 id 로 찾았어요(P435 역조회). 항목 이름·작곡가가 맞는 것만 썼고,
  근거 문구에 찾은 길(MusicBrainz 작품 id → 항목), 항목 작곡가(P86)와 우리 작곡가, 대조한 영어 제목을 줄마다 남겨요.
- 악장은 첫머리 값만 둬요(악장 안에서 바뀌어도). 박자는 악보 그림(IMSLP·archive.org·Commons 의 공개 판본)에서 읽은 것이 대부분이고,
  악보가 4/4 를 C, 2/2 를 ¢ 로 찍었을 때만 `symbol` 을 `common`·`cut` 으로 둬요. 위키백과 LilyPond 악보 예시는 4/4 를 늘 C 로 찍어서 기호 근거로 쓰지 않아요.
- tonic 철자는 프론트 `smufl.ts` 조표 표 키와 같아요(`Bb`·`Eb`·`F#`·`C#` …). 소문자 IMSLP 조(`{{K|c}}`)는 단조예요.

## 줄 모양

```json
{"kind":"piece","pieceId":75,"pieceTitle":"…","tonality":{"tonic":"C","mode":"minor"},"tonalitySource":"https://www.wikidata.org/wiki/…","tonalityEvidence":"…"}
{"kind":"part","pieceId":75,"partKey":"…","partName":"I. Allegro con brio","tonality":{…},"tonalitySource":"…","tonalityEvidence":"…",
 "meter":{"beats":2,"unit":4,"symbol":null},"meterSource":"…","meterSourceKind":"score","meterEvidence":"…"}
```

적재기는 작품 id + 제목, 악장 (작품 id, part_key) + 영어 이름이 DB 와 같을 때만 넣고, 다르면 건너뛰고 보고서(`skipped`)에 남겨요.
값이 null 인 줄은 행을 지워요. 같은 입력을 다시 넣으면 바뀌는 것이 없어요.

## 결과

- 작품: `/comparison-pieces` 257곡 중 조성 153곡(Wikidata 124, IMSLP 23, 위키백과 6), null 104곡.
- 악장: 여러 구간 작품 23곡 중 `piece_parts` 가 있는 17곡의 121악장. 조성 120(de.wikipedia 47, IMSLP 45, en.wikipedia 28), 박자 116(악보 115, 위키백과 문장 1).
  기호 C 33, ¢ 16. 나머지 6곡(129·148·69·26024·78·140)은 악장 행이 없어 이번에 넣지 않았어요.
- 운명 교향곡(75) 박자: 2/4 · 3/8 · 3/4 · 4/4(C). Eulenburg 판 악보에서 확인했어요.

## 고른 것(검토 대상)

- 작품 null: 166·211(Wikidata 값 둘), 155·15339·14951(판본마다 조 다름, BWV 106 은 옛 판 E♭·신 바흐 전집 F), 202(모음곡),
  379(조표 없는 곡), 26036(안단테 G장조·폴로네즈 E♭장조라 Wikidata 의 E♭ 장조를 쓰지 않음).
- 성악·편곡 곡은 연주마다 옮겨 부를 수 있어요(예: 443 아베 마리아 B♭장조). 값은 원곡 출처 기준이에요.
- 378 짐노페디 1번은 IMSLP `{{K|D}}`(장조)를 썼어요. 위키백과는 'D major / D minor' 둘 다 적어요.
- 황제 협주곡 2악장은 악보대로 ¢(위키백과는 4/4). 모차르트 레퀴엠 Introitus 는 옛 모차르트 전집 C(1800 초판은 ¢), Kyrie 는 4/4 기호 없음.
- Lux aeterna·Communio 조는 de.wikipedia 의 D단조(en 은 'B♭ major – D minor'). 어린이 정경 「무서워」는 de 의 G장조(en 은 'E minor – G major').
- 골드베르크 11변주 12/16(필사본은 12/8), 26변주는 첫 마디에 박자표가 둘(18/16·3/4)이라 null, 30변주는 C. 아리아 다 카포는 박자만 있고 조는 null.
- 쇼팽 Op.25-7 은 첫 마디에 박자표가 없어 null. 쇼스타코비치 악장 박자는 공개 악보가 없어 null.

조사 기록(원본 응답·악장 조사표·빌드 스크립트)은 저장소 밖 `seed-runs/tonality-2026-12-10/` 에 있어요.
