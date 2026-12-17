"""상 이름 → 기준 묶음, 묶음별 목록 문서와 연주자 문서에서 찾을 낱말.

award_name 이 같은 상을 여러 표기로 적은 경우(그라모폰 5가지 등)를 손으로 묶었다.
pages: (언어, 제목) 목록. 공식 역대 입상자 표를 못 구한 묶음은 위키백과 목록 문서를 쓴다.
"""

from typing import Any

GRAMMY_PAGES = {
    "solo": [
        "Grammy Award for Best Classical Instrumental Solo",
        "Grammy Award for Best Instrumental Soloist(s) Performance (with orchestra)",
        "Grammy Award for Best Instrumental Soloist Performance (without orchestra)",
    ],
    "chamber": [
        "Grammy Award for Best Chamber Music/Small Ensemble Performance",
        "Grammy Award for Best Chamber Music Performance",
    ],
    "orchestral": ["Grammy Award for Best Orchestral Performance"],
    "opera": ["Grammy Award for Best Opera Recording"],
    "vocal": ["Grammy Award for Best Classical Solo Vocal Album"],
    "choral": ["Grammy Award for Best Choral Performance"],
    "album": ["Grammy Award for Best Classical Album"],
    "lifetime": ["Grammy Lifetime Achievement Award"],
}
ALL_GRAMMY = [p for ps in GRAMMY_PAGES.values() for p in ps]

GRAMMY_CATEGORY = {
    "최우수 기악 솔로": "solo",
    "최우수 기악 솔로 퍼포먼스": "solo",
    "최우수 클래식 기악 솔로": "solo",
    "최우수 실내악 퍼포먼스": "chamber",
    "최우수 오케스트라 퍼포먼스": "orchestral",
    "최우수 오페라 레코딩": "opera",
    "최우수 클래식 보컬 솔로": "vocal",
    "최우수 클래식 솔로 보컬": "vocal",
    "최우수 합창 퍼포먼스": "choral",
    "평생 공로상": "lifetime",
}

# 묶음 키: (award_name 들, 목록 문서, 연주자 문서에서 찾을 낱말)
GROUPS: dict[str, dict[str, Any]] = {
    "grammy": {
        "names": [
            "그래미상",
            "총 6회 이상 그래미 어워드 수상 (베토벤 피아노 협주곡 전곡, 브람스 협주곡 등)",
            "그래미 어워드 총 25회 수상 (호로비츠 인 모스크바 등)",
            "그래미 평생 공로상",
        ],
        "pages": [("en", p) for p in ALL_GRAMMY],
        "kw": ["Grammy", "그래미"],
    },
    "gramophone": {
        "names": [
            "그라모폰 어워드",
            "그라모폰 클래식 뮤직 어워드",
            "영국 그라모폰상",
            "그라모폰 상",
        ],
        "pages": [("en", "Gramophone Classical Music Awards")],
        "kw": ["Gramophone", "그라모폰", "그라모폰"],
    },
    "gramophone_hof": {
        "names": ["그람모폰 명예의 전당"],
        "pages": [("en", "Gramophone Hall of Fame")],
        "kw": ["Hall of Fame", "명예의 전당"],
    },
    "tchaikovsky": {
        "names": ["차이콥스키 국제 콩쿠르", "차이콥스키 국제 콩쿠르 4위"],
        "pages": [("en", "International Tchaikovsky Competition")],
        "kw": ["Tchaikovsky Competition", "Tchaikovsky International", "차이콥스키"],
    },
    "tchaikovsky_young": {
        "names": ["차이콥스키 국제 청소년 콩쿠르"],
        "pages": [],
        "kw": ["Tchaikovsky", "차이콥스키"],
    },
    "echo": {
        "names": ["에코 클래식 어워드"],
        "pages": [("de", "Liste der Echo-Klassik-Preisträger")],
        "kw": ["Echo Klassik", "ECHO Klassik", "Echo", "에코"],
    },
    "cliburn": {
        "names": ["반 클라이번 국제 피아노 콩쿠르"],
        "pages": [
            ("en", "Van Cliburn International Piano Competition"),
            ("en", "Second Van Cliburn International Piano Competition"),
            ("en", "Thirteenth Van Cliburn International Piano Competition"),
            ("en", "Fourteenth Van Cliburn International Piano Competition"),
            ("en", "Sixteenth Van Cliburn International Piano Competition"),
        ],
        "kw": ["Cliburn", "클라이번"],
    },
    "chopin": {
        "names": ["쇼팽 국제 피아노 콩쿠르", "제9회 쇼팽 국제 피아노 콩쿠르 우승"],
        "pages": [
            ("en", "International Chopin Piano Competition"),
            ("en", "VI International Chopin Piano Competition"),
            ("en", "VII International Chopin Piano Competition"),
            ("en", "IX International Chopin Piano Competition"),
            ("en", "XV International Chopin Piano Competition"),
            ("en", "XVII International Chopin Piano Competition"),
            ("en", "XVIII International Chopin Piano Competition"),
        ],
        "kw": ["Chopin Competition", "Chopin Piano Competition", "Chopin International", "쇼팽"],
    },
    "rps": {
        "names": ["로열 필하모닉 협회 상", "영국 왕립 필하모닉 협회 금메달"],
        "pages": [("en", "Royal Philharmonic Society Music Awards")],
        "kw": ["Royal Philharmonic Society", "RPS", "로열 필하모닉 협회", "왕립 필하모닉 협회"],
    },
    "qe": {
        "names": ["퀸 엘리자베스 콩쿠르"],
        "pages": [("en", "Queen Elisabeth Competition")],
        "kw": ["Queen Elisabeth", "퀸 엘리자베스", "엘리자베트"],
    },
    "leeds": {
        "names": ["리즈 국제 피아노 콩쿠르"],
        "pages": [("en", "Leeds International Piano Competition")],
        "kw": ["Leeds", "리즈"],
    },
    "victoires": {
        "names": ["비크투아르 드 라 뮤지크 클래식"],
        "pages": [
            ("fr", "Victoires de la musique classique"),
            ("en", "Victoires de la musique classique"),
        ],
        "kw": ["Victoire", "빅투아르"],
    },
    "paganini": {
        "names": ["파가니니 국제 바이올린 콩쿠르"],
        "pages": [("en", "Paganini Competition")],
        "kw": ["Paganini", "파가니니"],
    },
    "sibelius": {
        "names": ["시벨리우스 국제 바이올린 콩쿠르"],
        "pages": [("en", "International Jean Sibelius Violin Competition")],
        "kw": ["Sibelius", "시벨리우스"],
    },
    "avery_fisher": {
        "names": ["에이버리 피셔 상"],
        "pages": [("en", "Avery Fisher Prize")],
        "kw": ["Avery Fisher Prize", "에이버리 피셔"],
    },
    "avery_fisher_grant": {
        "names": ["에이버리 피셔 커리어 그랜트"],
        "pages": [("en", "Avery Fisher Career Grant")],
        "kw": ["Avery Fisher Career Grant", "에이버리 피셔"],
    },
    "leventritt": {
        "names": ["레번트릿 국제 콩쿠르", "에드거 레번트릿 콩쿠르"],
        "pages": [("en", "Leventritt Competition")],
        "kw": ["Leventritt", "레번트릿", "레벤트리트"],
    },
    "kbe": {
        "names": [
            "대영 제국 기사단 (KBE)",
            "대영 제국 기사단 (CBE)",
            "대영 제국 훈장 (CBE)",
            "대영제국 훈장 2등급 (KBE, 명에 기사작위)",
        ],
        "pages": [],
        "kw": [
            "KBE",
            "CBE",
            "knighted",
            "Knight",
            "Order of the British Empire",
            "대영 제국",
            "대영제국",
        ],
    },
    "bbc_mag": {
        "names": ["BBC 뮤직 매거진 상", "BBC 뮤직 매거진 어워드"],
        "pages": [("en", "BBC Music Magazine")],
        "kw": ["BBC Music Magazine", "BBC 뮤직"],
    },
    "credit_suisse": {
        "names": ["크레디트 스위스 영 아티스트 어워드"],
        "pages": [],
        "kw": ["Credit Suisse", "크레디트 스위스"],
    },
    "legion": {
        "names": ["프랑스 레지옹 도뇌르 훈장", "레지옹 도뇌르 훈장"],
        "pages": [],
        "kw": [
            "Légion d'honneur",
            "Legion of Honour",
            "Legion of Honor",
            "Légion d’honneur",  # noqa: RUF001
            "레지옹 도뇌르",
        ],
    },
    "hamamatsu": {
        "names": ["하마마쓰 국제 피아노 콩쿠르", "하마마쓰 국제 피아노 콩쿠르 1위"],
        "pages": [("en", "Hamamatsu International Piano Competition")],
        "kw": ["Hamamatsu", "하마마쓰"],
    },
    "isang_yun": {
        "names": ["윤이상 국제 음악 콩쿠르"],
        "pages": [("en", "Isang Yun Competition")],
        "kw": ["Isang Yun", "윤이상"],
    },
    "cleveland": {
        "names": ["클리블랜드 국제 피아노 콩쿠르"],
        "pages": [("en", "Cleveland International Piano Competition")],
        "kw": ["Cleveland International", "클리블랜드"],
    },
    "ard": {
        "names": ["뮌헨 ARD 국제 음악 콩쿠르"],
        "pages": [
            ("en", "ARD International Music Competition"),
            ("de", "Internationaler Musikwettbewerb der ARD"),
        ],
        "kw": ["ARD", "뮌헨"],
    },
    "indianapolis": {
        "names": ["인디애나폴리스 국제 바이올린 콩쿠르"],
        "pages": [("en", "International Violin Competition of Indianapolis")],
        "kw": ["Indianapolis", "인디애나폴리스"],
    },
    "gilmore": {
        "names": ["길모어 영 아티스트 상", "길모어 아티스트 상"],
        "pages": [("en", "Gilmore Artist Award")],
        "kw": ["Gilmore", "길모어"],
    },
    "rubinstein": {
        "names": ["루빈슈타인 국제 피아노 마스터 콩쿠르"],
        "pages": [("en", "Arthur Rubinstein International Piano Master Competition")],
        "kw": ["Rubinstein", "루빈스타인", "루빈슈타인"],
    },
    "opus": {
        "names": ["오푸스 클래식 어워드"],
        "pages": [("de", "Liste der Opus-Klassik-Preisträger")],
        "kw": ["Opus Klassik", "OPUS", "오푸스"],
    },
    "russia_pa": {
        "names": ["러시아 인민 예술가", "명예 훈장"],
        "pages": [],
        "kw": ["People's Artist", "인민 예술가", "인민예술가"],
    },
    "kammersaenger": {
        "names": ["바이에른 궁정 가수", "오페르베트만 (Kammersänger)", "궁정가수 (Kammersänger)"],
        "pages": [("de", "Kammersänger")],
        "kw": ["Kammersänger", "Kammersängerin", "궁정 가수", "궁정가수", "캄머쟁어"],
    },
    "peru_sun": {
        "names": ["페루 최고 영예 훈장"],
        "pages": [],
        "kw": ["Order of the Sun", "태양 훈장"],
    },
    "geneva": {
        "names": ["제네바 국제 음악 콩쿠르"],
        "pages": [("en", "Geneva International Music Competition")],
        "kw": ["Geneva", "제네바"],
    },
    "montreal": {
        "names": ["몬트리올 국제 음악 콩쿠르"],
        "pages": [("en", "Montreal International Music Competition")],
        "kw": ["Montreal", "몬트리올"],
    },
    "bbc_young": {
        "names": ["BBC 영 뮤지션 오브 더 이어"],
        "pages": [("en", "BBC Young Musician")],
        "kw": ["BBC Young Musician", "BBC 영 뮤지션"],
    },
    "juno": {
        "names": ["주노상"],
        "pages": [
            ("en", "Juno Award for Classical Album of the Year – Large Ensemble"),  # noqa: RUF001
            ("en", "Juno Award for Classical Album of the Year – Solo or Chamber Ensemble"),  # noqa: RUF001
            ("en", "Juno Awards of 1995"),
            ("en", "Juno Awards of 2013"),
        ],
        "kw": ["Juno", "주노"],
    },
    "kennedy": {
        "names": ["케네디 센터 명예상", "케네디 센터 공로상"],
        "pages": [("en", "Kennedy Center Honors")],
        "kw": ["Kennedy Center", "케네디 센터"],
    },
    "brit": {
        "names": ["브리트 어워드"],
        "pages": [("en", "Brit Awards")],
        "kw": ["Brit Award", "BRIT", "브릿", "브리트"],
    },
    "classic_brit": {
        "names": ["클래식 브리트 어워드"],
        "pages": [("en", "Classic Brit Awards")],
        "kw": ["Classic Brit", "Classical Brit", "클래식 브릿"],
    },
    "sonning": {
        "names": ["레오니 소닝 음악상"],
        "pages": [("en", "Léonie Sonning Music Prize")],
        "kw": ["Sonning", "소닝"],
    },
    "royal_warrant": {
        "names": ["영국 왕실 지정"],
        "pages": [],
        "kw": ["Royal", "patron", "Patron"],
    },
    "medal_freedom": {
        "names": ["미국 대통령 자유 훈장"],
        "pages": [("en", "List of Presidential Medal of Freedom recipients")],
        "kw": ["Medal of Freedom", "자유 훈장", "자유훈장"],
    },
    "medal_arts": {
        "names": ["미국 국가 예술 훈장", "미국 예술 훈장"],
        "pages": [("en", "National Medal of Arts")],
        "kw": ["National Medal of Arts", "예술 훈장"],
    },
    "olivier": {
        "names": ["올리비에 상", "로렌스 올리비에 상"],
        "pages": [("en", "Laurence Olivier Award for Outstanding Achievement in Opera")],
        "kw": ["Olivier", "올리비에"],
    },
    "praemium": {
        "names": ["프리미엄 임페리알"],
        "pages": [("en", "Praemium Imperiale")],
        "kw": ["Praemium Imperiale", "고松宮", "세계문화상", "프리미엄 임페리알"],
    },
    "karajan": {
        "names": ["카라얀 상"],
        "pages": [
            ("en", "Herbert von Karajan Music Prize"),
            ("de", "Herbert-von-Karajan-Musikpreis"),
        ],
        "kw": ["Karajan", "카라얀"],
    },
    "edison": {
        "names": ["에디슨 어워드"],
        "pages": [("en", "Edison Award")],
        "kw": ["Edison", "에디슨"],
    },
    "intl_opera": {
        "names": ["인터내셔널 오페라 어워드 독자상"],
        "pages": [("en", "International Opera Awards")],
        "kw": ["International Opera Award", "Opera Award"],
    },
    "macarthur": {
        "names": ["맥아더 펠로우십"],
        "pages": [("en", "MacArthur Fellows Program")],
        "kw": ["MacArthur", "맥아더"],
    },
    "suntory": {
        "names": ["산토리 음악상"],
        "pages": [("en", "Suntory Music Award")],
        "kw": ["Suntory", "산토리"],
    },
    "beethoven_comp": {
        "names": ["루트비히 판 베토벤 국제 피아노 콩쿠르 우승"],
        "pages": [("en", "International Beethoven Piano Competition Vienna")],
        "kw": ["Beethoven", "베토벤"],
    },
    "sydney": {
        "names": ["시드니 국제 피아노 콩쿠르 1위"],
        "pages": [("en", "Sydney International Piano Competition")],
        "kw": ["Sydney", "시드니"],
    },
    "jaen": {
        "names": ["스페인 하엔 국제 피아노 콩쿠르 1위"],
        "pages": [("en", "Premio Jaén")],
        "kw": ["Jaén", "Jaen", "하엔"],
    },
    "prague": {
        "names": ["프라하의 봄 국제 음악 콩쿠르 1위"],
        "pages": [("en", "Prague Spring International Music Festival")],
        "kw": ["Prague", "프라하"],
    },
    "clara_haskil": {
        "names": ["클라라 하스킬 국제 피아노 콩쿠르"],
        "pages": [("en", "Clara Haskil International Piano Competition")],
        "kw": ["Haskil", "하스킬"],
    },
    "viotti": {
        "names": ["비오티 국제 콩쿠르"],
        "pages": [("en", "Viotti International Music Competition")],
        "kw": ["Viotti", "비오티"],
    },
    "wieniawski": {
        "names": ["비에니아프스키 국제 바이올린 콩쿠르"],
        "pages": [("en", "Henryk Wieniawski Violin Competition")],
        "kw": ["Wieniawski", "비에니아프스키"],
    },
    "sendai": {
        "names": ["센다이 국제 음악 콩쿠르"],
        "pages": [("en", "Sendai International Music Competition")],
        "kw": ["Sendai", "센다이"],
    },
    "flesch": {
        "names": ["칼 플레시 국제 바이올린 콩쿠르"],
        "pages": [("en", "Carl Flesch International Violin Competition")],
        "kw": ["Flesch", "플레시"],
    },
    "menuhin": {
        "names": ["예후디 메뉴인 국제 바이올린 콩쿠르"],
        "pages": [("en", "Yehudi Menuhin International Competition for Young Violinists")],
        "kw": ["Menuhin", "메뉴인"],
    },
    "naumburg": {
        "names": ["나움부르크 국제 피아노 콩쿠르"],
        "pages": [("en", "Walter W. Naumburg Foundation")],
        "kw": ["Naumburg", "나움부르크"],
    },
    "enescu": {
        "names": ["에네스쿠 국제 콩쿠르"],
        "pages": [("en", "George Enescu International Competition")],
        "kw": ["Enescu", "에네스쿠"],
    },
    "mahler_cond": {
        "names": ["구스타프 말러 지휘 콩쿠르"],
        "pages": [("en", "Gustav Mahler Conducting Competition")],
        "kw": ["Mahler", "말러"],
    },
    "operalia": {
        "names": ["도밍고 오페랄리아 국제 성악 콩쿠르"],
        "pages": [("en", "Operalia")],
        "kw": ["Operalia", "오페랄리아"],
    },
    "dublin": {"names": ["더블린 국제 피아노 콩쿠르"], "pages": [], "kw": ["Dublin", "더블린"]},
    "london_piano": {
        "names": ["런던 국제 피아노 콩쿠르"],
        "pages": [],
        "kw": ["London International Piano", "London", "런던"],
    },
    "cologne": {
        "names": ["쾰른 국제 피아노 콩쿠르"],
        "pages": [],
        "kw": ["Cologne", "Köln", "쾰른"],
    },
}

# 표가 없는 한 줄짜리 상·국내 상·명예: 목록 없이 연주자 문서만 본다
SINGLE_KW: dict[str, list[str]] = {
    "황금 기사상 (Golden Knight Award)": ["Golden Knight", "황금 기사", "Cavaliere"],
    "카를로 알베르토 카펠리 국제 콩쿠르": ["Cappelli", "카펠리"],
    "트라이엄프 상 (Triumph Award)": ["Triumph", "트라이엄프"],
    "엘베 필하모니 음악상": ["Elbphilharmonie", "엘베"],
    "미국 예술 과학 아카데미": ["American Academy of Arts and Sciences", "예술 과학 아카데미"],
    "베르비에 페스티벌 아카데미 상": ["Verbier", "베르비에"],
    "한국음악협회 해외파견 콩쿠르": ["음악협회", "해외파견"],
    "맥아더 펠로우십": ["MacArthur", "맥아더"],
    "크리스탈 상": ["Crystal Award", "크리스탈"],
    "프랑크푸르트 유럽 문화상": [
        "Frankfurt",
        "European Culture",
        "Europäischer Kulturpreis",
        "프랑크푸르트",
    ],
    "바그너 명예 훈장": ["Wagner", "바그너"],
    "바이에른 막시밀리안 훈장": ["Maximilian", "막시밀리안"],
    "올해의 지휘자상": ["Conductor of the Year", "Dirigent des Jahres", "올해의 지휘자"],
    "한스 가보르 벨베데레 성악 콩쿠르": ["Belvedere", "벨베데레"],
    "프랑코 아바티 상": ["Abbiati", "아비아티", "아바티"],
    "빈 황금 훈장": ["Gold", "황금"],
    "예술의전당 예술대상": ["예술의전당"],
    "카사도 국제 첼로 콩쿠르": ["Cassadó", "Cassado", "카사도"],
    "할리우드 명예의 거리": ["Walk of Fame", "명예의 거리"],
    "호르헤 볼렛 국제 피아노 콩쿠르": ["Bolet", "볼렛"],
    "오픈 클래식 상": ["Open Classic", "오픈 클래식"],
    "모스크바 국제 그랜드 피아노 콩쿠르": ["Grand Piano", "그랜드 피아노"],
    "이대웅 성악 콩쿠르": ["이대웅"],
    "금호 영 아티스트": ["Kumho", "금호"],
    "난파 음악 콩쿠르": ["Nanpa", "난파"],
    "삼익-자일러 피아노 콩쿠르": ["Samick", "삼익"],
    "레너드 로즈 국제 첼로 콩쿠르": ["Leonard Rose", "로즈"],
    "카를로스 모렐리 국제 성악 콩쿠르": ["Morelli", "모렐리"],
    "오페라 뉴스상": ["Opera News", "오페라 뉴스"],
    "한국음악상": ["한국음악상"],
    "한국평론가협회 올해의 음악가상": ["평론가", "올해의 음악가"],
    "한국의 10대 연주단체 선정": ["10대"],
    "일본 레코드 아카데미상": ["Record Academy", "레코드 아카데미", "レコード・アカデミー"],
    "교향악단 연주 평가 1위": ["평가"],
    "폴란드 '문화 훈장 - 글로리아 아르티스' 금메달": ["Gloria Artis", "글로리아 아르티스"],
    "폴란드 부활 기사단 훈장": ["Polonia Restituta", "부활"],
    "안톤 루빈스타인 국제 콩쿠르": [
        "Anton Rubinstein",
        "Rubinstein Competition",
        "안톤 루빈스타인",
    ],
    "앨라배마 국제 피아노 콩쿠르 1위": ["Alabama", "앨라배마"],
    "바르샤바 작곡가 국제 콩쿠르 1위": ["Warsaw", "바르샤바"],
    "동아 음악 콩쿠르": ["동아"],
    "중앙 음악 콩쿠르": ["중앙"],
    "모니우슈코 국제 성악 콩쿠르": ["Moniuszko", "모니우슈코"],
}


def group_of(award_name: str) -> str:
    for key, g in GROUPS.items():
        if award_name in g["names"]:
            return key
    return "single:" + award_name


def keywords_of(award_name: str) -> list[str]:
    key = group_of(award_name)
    if key.startswith("single:"):
        return SINGLE_KW.get(award_name, [award_name])
    kw: list[str] = GROUPS[key]["kw"]
    return kw


def pages_of(award_name: str) -> list[tuple[str, str]]:
    key = group_of(award_name)
    if key.startswith("single:"):
        return []
    pages: list[tuple[str, str]] = GROUPS[key]["pages"]
    return pages
