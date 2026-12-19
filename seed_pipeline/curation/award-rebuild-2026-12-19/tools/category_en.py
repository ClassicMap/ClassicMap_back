"""수상 부문의 영어 표기(artist_awards.category_en).

원문 부문명이 영어면 그대로 쓴다. 원문이 영어가 아니면(독일어 에코·오푸스, 프랑스어 빅투아르,
한국어 호암·대원 등) 같은 상의 영어 위키백과 문서에 대응 부문이 있을 때만 그 문서의 표기를 쓰고,
없으면 None 이다. 뜻을 옮겨 새로 짓지 않는다.
문서 표기는 그대로 두고 첫 글자만 대문자로 맞춘다.
"""

import re

GRAMMY_PREFIX = "Grammy Award for "

# 원문이 영어가 아닌 상: 원문 부문 → 같은 상 영어 문서의 부문 표기
# Echo Klassik(en, oldid=1366280200) 「Ceremonies」 표의 칸 머리. 이 셋 밖의 부문은 문서에 없다.
ECHO_EN: dict[str, str] = {
    "Sängerin des Jahres": "Female Singer of the Year",
    "Sänger des Jahres": "Male Singer of the Year",
    "Dirigent/Dirigentin des Jahres": "Conductor of the Year",
}
# Opus Klassik(en, oldid=1383956810) 절 이름
OPUS_EN: dict[str, str] = {
    "Sängerin des Jahres": "Female singer of the year",
    "Sänger des Jahres": "Male singer of the year",
    "Dirigent*in des Jahres": "Conductor of the year",
    "Instrumentalist*in des Jahres": "Instrumentalist of the year",
    "Würdigung des Lebenswerkes einer Künstlerin/eines Künstlers": "Life's work",
    "Würdigung des Lebenswerkes": "Life's work",
}
# Victoires de la musique classique(en, oldid=1375101326) 「Categories」 목록
VICTOIRES_EN: dict[str, str] = {
    "Artiste lyrique de l'année": "Singer of the Year",
    "Révélation artiste lyrique": "Revelation opera singer",
    "Révélation, artiste lyrique": "Revelation opera singer",
    "Révélation artiste lyrique de l'année": "Revelation opera singer",
    "Soliste instrumental de l'année": "Instrumental soloist of the year",
    "Révélation soliste instrumental de l'année": "Revelation Instrumental Soloist of the Year",
    "Révélation soliste instrumental": "Revelation Instrumental Soloist of the Year",
    "Révélation, soliste instrumental": "Revelation Instrumental Soloist of the Year",
    "Révélation internationale de l'année": "International Revelation of the Year",
    "Chef d'orchestre de l'année": "Conductor of the Year",
    "Ensemble instrumental de l'année": "Instrumental Ensemble of the Year",
}
NON_ENGLISH_SOURCE: dict[str, dict[str, str]] = {
    "echo": ECHO_EN,
    "opus": OPUS_EN,
    "victoires": VICTOIRES_EN,
}
# 설정(specs)이 한국어 부문을 직접 주는 상: (상, 한국어 부문) → 영어 문서 표기
KOREAN_SPEC_EN: dict[tuple[str, str], str] = {
    # Grammy Lifetime Achievement Award(en) 문서 제목
    ("grammy_lifetime", "평생 공로상"): "Lifetime Achievement Award",
    # Edison Award(en, oldid=1386188640): 「''Oeuvreprijs'' (lifetime achievement award)」
    ("edison", "평생 공로상"): "Lifetime achievement award",
    # Ho-Am Prize in the Arts(en, oldid=1346616967):
    # 「awarded in five fields: Science, …, Arts and …」
    ("hoam", "예술상"): "Arts",
}
HANGUL = re.compile(r"[가-힣]")


def _cap(s: str) -> str:
    return s[:1].upper() + s[1:]


def category_en(key: str | None, src: str | None, page: str | None = None) -> str | None:
    """원문 부문(src)·원문 문서 제목(page)에서 영어 부문. 근거가 없으면 None."""
    if key == "grammy" and page and page.startswith(GRAMMY_PREFIX):
        return page[len(GRAMMY_PREFIX) :]
    if src is None:
        return None
    if key in NON_ENGLISH_SOURCE:
        en = NON_ENGLISH_SOURCE[key].get(src)
        return _cap(en) if en else None
    if key is not None and (key, src) in KOREAN_SPEC_EN:
        return KOREAN_SPEC_EN[(key, src)]
    if HANGUL.search(src):
        return None
    return src.replace("\u2019", "'")
