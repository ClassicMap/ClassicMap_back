"""상 묶음 키 → 화면에 넣을 값. 한국어 이름·종류·주최·표시 순서는 기존 줄 표기를 따른다.

기존 줄이 없는 상은 같은 종류의 기존 표기 방식(「○○ 국제 ○○ 콩쿠르」)으로 새로 적었다.
"""

from dataclasses import dataclass


@dataclass(frozen=True)
class Award:
    name: str
    name_en: str
    award_type: str
    organization: str
    display_order: int
    # 기존 수상 줄의 award_name 중 이 묶음으로 보는 이름(중복 판정용)
    aliases: tuple[str, ...] = ()


def comp(name: str, en: str, org: str, aliases: tuple[str, ...] = ()) -> Award:
    return Award(name, en, "Competition", org, 40, aliases)


def prize(
    name: str, en: str, org: str, aliases: tuple[str, ...] = (), kind: str = "Industry Award"
) -> Award:
    return Award(name, en, kind, org, 50, aliases)


AWARDS: dict[str, Award] = {
    "grammy": prize("그래미상", "Grammy Award", "Recording Academy"),
    "grammy_lifetime": prize(
        "그래미 평생 공로상", "Grammy Lifetime Achievement Award", "Recording Academy"
    ),
    "gramophone": prize(
        "그라모폰 어워드",
        "Gramophone Award",
        "Gramophone",
        ("그라모폰 클래식 뮤직 어워드", "영국 그라모폰상", "그라모폰 상"),
    ),
    "chopin": comp(
        "쇼팽 국제 피아노 콩쿠르",
        "International Chopin Piano Competition",
        "Fryderyk Chopin Institute",
        ("제9회 쇼팽 국제 피아노 콩쿠르 우승",),
    ),
    "tchaikovsky": comp(
        "차이콥스키 국제 콩쿠르",
        "International Tchaikovsky Competition",
        "International Tchaikovsky Competition",
        ("차이콥스키 국제 콩쿠르 4위",),
    ),
    "cliburn": comp(
        "반 클라이번 국제 피아노 콩쿠르",
        "Van Cliburn International Piano Competition",
        "Van Cliburn Foundation",
    ),
    "qe": comp(
        "퀸 엘리자베스 콩쿠르", "Queen Elisabeth Competition", "Queen Elisabeth Competition"
    ),
    "leeds": comp(
        "리즈 국제 피아노 콩쿠르",
        "Leeds International Piano Competition",
        "Leeds International Piano Competition",
    ),
    "paganini": comp(
        "파가니니 국제 바이올린 콩쿠르",
        "Paganini International Violin Competition",
        "Paganini Competition",
    ),
    "sibelius": comp(
        "시벨리우스 국제 바이올린 콩쿠르",
        "Sibelius International Violin Competition",
        "Sibelius Violin Competition",
    ),
    "indianapolis": comp(
        "인디애나폴리스 국제 바이올린 콩쿠르",
        "Indianapolis International Violin Competition",
        "Indianapolis Violin Competition",
    ),
    "rubinstein": comp(
        "루빈슈타인 국제 피아노 마스터 콩쿠르",
        "Arthur Rubinstein International Piano Master Competition",
        "Rubinstein International Piano Master Competition",
    ),
    "cleveland": comp(
        "클리블랜드 국제 피아노 콩쿠르",
        "Cleveland International Piano Competition",
        "Cleveland International Piano Competition",
    ),
    "busoni": comp(
        "부소니 국제 피아노 콩쿠르",
        "Ferruccio Busoni International Piano Competition",
        "Busoni Foundation",
    ),
    "enescu": comp(
        "에네스쿠 국제 콩쿠르",
        "George Enescu International Competition",
        "George Enescu International Competition",
        ("에네스쿠 국제 콩쿠르",),
    ),
    "mahler_cond": comp(
        "구스타프 말러 지휘 콩쿠르",
        "Gustav Mahler Conducting Competition",
        "Gustav Mahler Conducting Competition",
    ),
    "menuhin": comp(
        "예후디 메뉴인 국제 바이올린 콩쿠르",
        "Yehudi Menuhin International Violin Competition",
        "Menuhin Competition",
    ),
    "clara_haskil": comp(
        "클라라 하스킬 국제 피아노 콩쿠르",
        "Clara Haskil International Piano Competition",
        "Concours Clara Haskil",
    ),
    "sydney": comp(
        "시드니 국제 피아노 콩쿠르",
        "Sydney International Piano Competition",
        "Sydney International Piano Competition",
        ("시드니 국제 피아노 콩쿠르 1위",),
    ),
    "operalia": comp(
        "오페랄리아 국제 성악 콩쿠르", "Operalia, The World Opera Competition", "Operalia"
    ),
    "bbc_young": comp("BBC 영 뮤지션 오브 더 이어", "BBC Young Musician of the Year", "BBC"),
    "ard": comp(
        "뮌헨 ARD 국제 음악 콩쿠르",
        "Munich ARD International Music Competition",
        "ARD International Music Competition",
    ),
    "geneva": comp(
        "제네바 국제 음악 콩쿠르", "Geneva International Music Competition", "Concours de Genève"
    ),
    "hamamatsu": comp(
        "하마마쓰 국제 피아노 콩쿠르",
        "Hamamatsu International Piano Competition",
        "Hamamatsu International Piano Competition",
    ),
    "leventritt": comp(
        "레번트릿 국제 콩쿠르",
        "Leventritt International Competition",
        "Leventritt Competition",
        ("에드거 레번트릿 콩쿠르",),
    ),
    "montreal": comp(
        "몬트리올 국제 음악 콩쿠르",
        "Montreal International Music Competition",
        "Concours musical international de Montréal",
    ),
    "viotti": comp(
        "비오티 국제 콩쿠르",
        "Viotti International Music Competition",
        "Viotti International Music Competition",
    ),
    "flesch": comp(
        "칼 플레시 국제 바이올린 콩쿠르",
        "Carl Flesch International Violin Competition",
        "Carl Flesch International Violin Competition",
    ),
    # 아래 여섯은 목록 문서 설정이 없고, 지우는 줄을 연주자 문서 문장으로 다시 확인한 것만 넣는다
    "avery_fisher_grant": Award(
        "에이버리 피셔 커리어 그랜트",
        "Avery Fisher Career Grant",
        "Industry Award",
        "Lincoln Center for the Performing Arts",
        70,
    ),
    "cassado": comp(
        "카사도 국제 첼로 콩쿠르",
        "Gaspar Cassadó International Cello Competition",
        "Gaspar Cassadó International Cello Competition",
    ),
    "grand_piano": comp(
        "모스크바 국제 그랜드 피아노 콩쿠르",
        "Grand Piano Competition",
        "Grand Piano Competition",
    ),
    "morelli": comp(
        "카를로 모렐리 성악 콩쿠르",
        "Carlo Morelli Singing Competition",
        "Concurso de Canto Carlo Morelli",
        ("카를로스 모렐리 국제 성악 콩쿠르",),
    ),
    "beethoven_hk": comp(
        "루트비히 판 베토벤 국제 피아노 콩쿠르",
        "Ludwig van Beethoven International Piano Competition",
        "Ludwig van Beethoven International Piano Competition",
        ("루트비히 판 베토벤 국제 피아노 콩쿠르 우승",),
    ),
    "opernwelt": prize(
        "오페른벨트 올해의 지휘자",
        "Opernwelt Conductor of the Year",
        "Opernwelt",
        ("올해의 지휘자상",),
    ),
    "avery_fisher": prize(
        "에이버리 피셔 상", "Avery Fisher Prize", "Lincoln Center for the Performing Arts"
    ),
    "karajan": prize(
        "헤르베르트 폰 카라얀 음악상",
        "Herbert von Karajan Music Prize",
        "Festspielhaus Baden-Baden",
        ("카라얀 상",),
    ),
    "rps": prize(
        "로열 필하모닉 협회 상", "Royal Philharmonic Society Award", "Royal Philharmonic Society"
    ),
    "edison": prize("에디슨 어워드", "Edison Award", "Edison Klassiek"),
    "victoires": prize(
        "비크투아르 드 라 뮤지크 클래식",
        "Victoires de la Musique Classique",
        "Victoires de la Musique Classique",
    ),
    "frankfurt": prize("프랑크푸르트 음악상", "Frankfurt Music Prize", "Musikmesse Frankfurt"),
    "gilmore": prize(
        "길모어 아티스트 상",
        "Gilmore Artist Award",
        "Irving S. Gilmore International Keyboard Festival",
    ),
    "gilmore_young": prize(
        "길모어 영 아티스트 상",
        "Gilmore Young Artist Award",
        "Irving S. Gilmore International Keyboard Festival",
    ),
    "opera_news": prize("오페라 뉴스상", "Opera News Award", "Opera News"),
    "classic_brit": prize("클래식 브리트 어워드", "Classic BRIT Award", "BRIT Awards"),
    "echo": prize("에코 클래식 어워드", "Echo Klassik Award", "Echo Klassik"),
    "opus": prize("오푸스 클래식 어워드", "Opus Klassik Award", "Opus Klassik"),
    "sonning": prize(
        "레오니 소닝 음악상",
        "Léonie Sonning Music Prize",
        "Léonie Sonning Music Foundation",
        kind="Honor",
    ),
    "praemium": prize(
        "프리미엄 임페리알", "Praemium Imperiale", "Japan Art Association", kind="Honor"
    ),
    "kennedy": prize(
        "케네디 센터 명예상",
        "Kennedy Center Honors",
        "Kennedy Center",
        ("케네디 센터 공로상",),
        kind="Honor",
    ),
    "suntory": prize("산토리 음악상", "Suntory Music Award", "Suntory Foundation"),
    "intl_opera": prize(
        "인터내셔널 오페라 어워드",
        "International Opera Awards",
        "International Opera Awards",
        ("인터내셔널 오페라 어워드 독자상",),
    ),
    "olivier": prize("로렌스 올리비에 상", "Laurence Olivier Award", "Society of London Theatre"),
    "hoam": prize("호암상", "Ho-Am Prize", "호암재단", ("삼성호암상", "호암 예술상"), kind="Honor"),
    "daewon": prize("대원음악상", "Daewon Music Award", "대원문화재단"),
}

# 기존 줄의 다른 표기(요약 줄 포함) → 묶음 키
SUMMARY_NAMES: dict[str, str] = {
    "총 6회 이상 그래미 어워드 수상 (베토벤 피아노 협주곡 전곡, 브람스 협주곡 등)": "grammy",
    "그래미 어워드 총 25회 수상 (호로비츠 인 모스크바 등)": "grammy",
}

# 프랑스어 부문 이름 → 기존 줄 한국어 표기
CATEGORY_KO: dict[str, str] = {
    "Artist of the Year": "올해의 아티스트",
    "Young Artist of the Year": "올해의 젊은 아티스트",
    "Recording of the Year": "올해의 음반",
    "Orchestra of the Year": "올해의 오케스트라",
    "Soliste instrumental de l'année": "올해의 기악 솔로 아티스트",
    "Artiste lyrique de l'année": "올해의 성악가",
    "Révélation, soliste instrumental": "올해의 신인상 (기악)",
    "Révélation soliste instrumental": "올해의 신인상 (기악)",
    "Révélation artiste lyrique": "올해의 신인상 (성악)",
    "Révélation, artiste lyrique": "올해의 신인상 (성악)",
    "Chef d'orchestre de l'année": "올해의 지휘자",
    "Ensemble instrumental de l'année": "올해의 앙상블",
    "Female Artist of the Year": "올해의 여성 아티스트",
    "Male Artist of the Year": "올해의 남성 아티스트",
    "Young British Classical Performer": "올해의 젊은 클래식 퍼포머",
    "Outstanding Contribution to Music": "음악 공로상",
    "Lifetime Achievement Award": "평생 공로상",
    "Lifetime Achievement": "평생 공로상",
    "Lifetime Achievement in Music": "평생 공로상",
    "Révélation soliste instrumental de l'année": "올해의 신인상 (기악)",
    "Révélation artiste lyrique de l'année": "올해의 신인상 (성악)",
    "Révélation internationale de l'année": "올해의 해외 신인상",
    "International Artist of the Year": "올해의 해외 아티스트",
    "Readers\u2019 Award": "Readers' Award",
}

# 화면에서 상별로 묶이도록 같은 상은 같은 display_order 를 쓴다(API 는 display_order, 해 내림차순).
# 묶음 순서: 국제 콩쿠르 → 음반상 → 사람에게 주는 상 → 국내 상 → 연주자 문서로만 넣은 콩쿠르·상
GROUP_KEYS: list[str] = [
    "chopin",
    "tchaikovsky",
    "qe",
    "cliburn",
    "leeds",
    "rubinstein",
    "busoni",
    "paganini",
    "sibelius",
    "indianapolis",
    "ard",
    "geneva",
    "menuhin",
    "operalia",
    "cleveland",
    "enescu",
    "hamamatsu",
    "sydney",
    "clara_haskil",
    "montreal",
    "leventritt",
    "viotti",
    "flesch",
    "mahler_cond",
    "bbc_young",
    "grammy",
    "grammy_lifetime",
    "gramophone",
    "echo",
    "opus",
    "classic_brit",
    "victoires",
    "edison",
    "praemium",
    "sonning",
    "karajan",
    "kennedy",
    "avery_fisher",
    "avery_fisher_grant",
    "gilmore",
    "gilmore_young",
    "rps",
    "opera_news",
    "intl_opera",
    "olivier",
    "opernwelt",
    "frankfurt",
    "suntory",
    "hoam",
    "daewon",
    "cassado",
    "grand_piano",
    "morelli",
    "beethoven_hk",
]
GROUP_ORDER: dict[str, int] = {k: (i + 1) * 10 for i, k in enumerate(GROUP_KEYS)}
# 묶음 키가 없는 기존 줄(다른 콩쿠르·상·훈장)은 이 값부터 상 이름마다 하나씩
OTHER_ORDER_START = (len(GROUP_KEYS) + 1) * 10

# 한 해에 여러 부문을 주는 상: 남는 줄과 해가 1년 다르더라도 부문이 다르면 다른 수상이다
MULTI_CATEGORY = {
    "grammy",
    "gramophone",
    "echo",
    "opus",
    "classic_brit",
    "victoires",
    "rps",
    "intl_opera",
    "daewon",
}

# 묶음 키가 없는 기존 줄 가운데 같은 상을 다르게 적은 것 → (이름, 영어 이름, 종류, 주최)
OTHER_CANON: dict[str, tuple[str, str, str, str]] = {
    "프랑스 레지옹 도뇌르 훈장": ("레지옹 도뇌르 훈장", "Legion of Honour", "Honor", "프랑스 정부"),
    "레지옹 도뇌르 훈장": ("레지옹 도뇌르 훈장", "Legion of Honour", "Honor", "프랑스 정부"),
    "미국 대통령 자유 훈장": (
        "미국 대통령 자유 훈장",
        "Presidential Medal of Freedom",
        "Honor",
        "백악관",
    ),
    "미국 예술 훈장": ("미국 국가 예술 훈장", "National Medal of Arts", "Honor", "백악관"),
    "미국 국가 예술 훈장": ("미국 국가 예술 훈장", "National Medal of Arts", "Honor", "백악관"),
    "대영 제국 기사단 (CBE)": (
        "대영 제국 훈장 (CBE)",
        "Commander of the Order of the British Empire (CBE)",
        "Honor",
        "영국 왕실",
    ),
    "대영 제국 훈장 (CBE)": (
        "대영 제국 훈장 (CBE)",
        "Commander of the Order of the British Empire (CBE)",
        "Honor",
        "영국 왕실",
    ),
    "프라하의 봄 국제 음악 콩쿠르 1위": (
        "프라하의 봄 국제 음악 콩쿠르",
        "Prague Spring International Music Competition",
        "Competition",
        "Prague Spring International Music Competition",
    ),
    "스페인 하엔 국제 피아노 콩쿠르 1위": (
        "하엔 국제 피아노 콩쿠르",
        "Jaén International Piano Competition",
        "Competition",
        "Jaén International Piano Competition",
    ),
}

# 이름에 순위를 붙여 적은 기존 줄(「… 1위」「… 우승」) → 순위 칸이 비었을 때 채울 값
RANK_IN_NAME: list[tuple[str, str]] = [
    (r"\s*(?:우승|1위)$", "1st Prize / Winner"),
    (r"\s*2위$", "2nd Prize"),
    (r"\s*3위$", "3rd Prize"),
    (r"\s*4위$", "4th Prize"),
]

# 독일 음반상(에코·오푸스)·그라모폰 부문 → 한국어(기존 줄 표기를 따름). 없는 것은 원문 그대로.
# 콩쿠르의 「Piano」 같은 같은 글자가 바뀌지 않게 상별로 둔다.
GERMAN_CATEGORY_KO: dict[str, str] = {
    "Sängerin des Jahres": "올해의 여성 성악가",
    "Sänger des Jahres": "올해의 남성 성악가",
    "Instrumentalist/Instrumentalistin des Jahres": "올해의 기악 솔로",
    "Instrumentalist*in des Jahres": "올해의 기악 솔로",
    "Dirigent/Dirigentin des Jahres": "올해의 지휘자",
    "Dirigent*in des Jahres": "올해의 지휘자",
    "Ensemble/Orchester des Jahres": "올해의 앙상블·오케스트라",
    "Nachwuchskünstler des Jahres": "올해의 신인",
    "Nachwuchskünstler*in des Jahres": "올해의 신인",
    "Würdigung des Lebenswerkes": "평생 공로상",
    "Würdigung des Lebenswerkes einer Künstlerin/eines Künstlers": "평생 공로상",
    "Konzerteinspielung des Jahres": "올해의 협주곡 음반",
    "Kammermusik-Einspielung des Jahres": "올해의 실내악 음반",
    "Kammermusikeinspielung des Jahres": "올해의 실내악 음반",
    "Sinfonische Einspielung des Jahres": "올해의 교향곡 음반",
    "Operneinspielung des Jahres": "올해의 오페라 음반",
    "Chorwerke-, Oratorien-, Messen-Einspielung des Jahres": "올해의 합창 음반",
    "Chorwerkeinspielung des Jahres": "올해의 합창 음반",
    "Solistische Einspielung des Jahres": "올해의 독주 음반",
    "Solistische Einspielung des Jahres (Gesang und Instrument)": "올해의 독주 음반",
    "Liedeinspielung des Jahres": "올해의 가곡 음반",
    "Welt-Ersteinspielung des Jahres": "올해의 세계 초연 음반",
    "Weltersteinspielung des Jahres": "올해의 세계 초연 음반",
    "Einspielung des Jahres im Repertoirebereich Alte Musik": "올해의 고음악 음반",
    "Einspielung des Jahres mit Musik des 20. Jahrhunderts": "올해의 20세기 음악 음반",
    "Operetten-, Musical-, Filmmusikeinspielung des Jahres": "올해의 오페레타·뮤지컬·영화음악 음반",
    "Bestseller des Jahres": "올해의 베스트셀러",
    "Bestseller*in des Jahres": "올해의 베스트셀러",
    "Klassik ohne Grenzen": "클래식 크로스오버",
    "Klassik ohne Grenzen und Klassik ohne Grenzen live": "클래식 크로스오버",
    "Live-Performance des Jahres (Solist*in und Ensemble/Orchester)": "올해의 라이브 공연",
    "Welt am Sonntag Publikumspreis": "관객상",
    "Klassik-Musik-Video des Jahres / Musik-DVD/Blu-ray-Produktion des Jahres": "올해의 음악 영상",
    "Musik-DVD-/Blu-ray-Produktion des Jahres": "올해의 음악 영상",
    "Audiovisuelle Musikproduktion des Jahres": "올해의 음악 영상",
    "Videoclip des Jahres": "올해의 뮤직비디오",
    "Klassik für Kinder": "어린이를 위한 클래식",
    "Innovatives Konzert des Jahres": "올해의 혁신 공연",
    "Tournee des Jahres": "올해의 투어",
    "Neue Klassik / Neoklassik": "네오클래식",
}
GRAMOPHONE_CATEGORY_KO: dict[str, str] = {
    "Chamber": "실내악 부문",
    "Concerto": "협주곡 부문",
    "Orchestral": "오케스트라 부문",
    "Instrumental": "기악 부문",
    "Solo Vocal": "보컬 부문",
    "Vocal": "보컬 부문",
    "Opera": "오페라 부문",
    "Choral": "합창 부문",
    "Early Music": "고음악 부문",
    "Baroque Instrumental": "바로크 기악 부문",
    "Baroque Vocal": "바로크 보컬 부문",
    "Contemporary": "현대음악 부문",
    "Recital": "리사이틀 부문",
    "Piano": "피아노 부문",
    "Song": "가곡 부문",
    "Debut Recording": "데뷔 음반 부문",
    "Concept Album": "콘셉트 앨범 부문",
    "Lifetime Achievement Award": "평생 공로상",
    "Special Achievement Award": "특별 공로상",
    "Special Achievement": "특별 공로상",
    "Outstanding Achievement Award": "공로상",
    "Record of the Year": "올해의 음반",
    "Operatic": "오페라 부문",
    "Opera Recording": "오페라 부문",
    "Historic": "역사적 녹음 부문",
    "Historic Reissue": "역사적 녹음 부문 (재발매)",
    "Historic Archive": "역사적 녹음 부문 (아카이브)",
    "Historical Non-Vocal": "역사적 녹음 부문 (기악)",
    "Non-Vocal Historic": "역사적 녹음 부문 (기악)",
    "Historical Vocal": "역사적 녹음 부문 (성악)",
    "Editor's Choice": "편집자 선정상",
    "The Gold Disc": "골드 디스크",
    "DVD": "DVD 부문",
    "DVD Performance": "DVD 공연 부문",
    "DVD Documentary": "DVD 다큐멘터리 부문",
    "Video": "영상 부문",
    "20th-Century Orchestral": "20세기 오케스트라 부문",
    "20th-Century Vocal": "20세기 보컬 부문",
    "20th-Century Concerto": "20세기 협주곡 부문",
    "20th-Century Chamber": "20세기 실내악 부문",
    "Classic FM People's Choice Award": "클래식 FM 청취자상",
    "Classic FM Listeners' Choice Award": "클래식 FM 청취자상",
    "Classic FM Listeners' Choice": "클래식 FM 청취자상",
    "Britannia Music Members' Award": "브리태니아 뮤직 회원상",
    "Spatial Audio": "공간 음향 부문",
    "Music Theatre": "뮤지컬 부문",
    "Remastered CD": "리마스터 부문",
    "Best-Selling Disc": "최다 판매 음반",
    "Best-Selling Record": "최다 판매 음반",
    "Period Performance": "시대 악기 연주 부문",
    "Early Baroque Music": "초기 바로크 부문",
    "Early Opera": "초기 오페라 부문",
    "Voice & Ensemble": "성악·앙상블 부문",
    "Film Music": "영화음악 부문",
    "Orchestra of the Year": "올해의 오케스트라",
}

BRIT_CATEGORY_KO: dict[str, str] = {
    "Album of the Year": "올해의 앨범",
    "Classical Recording of the Year": "올해의 클래식 음반",
    "Critics Award": "비평가상",
    "Critics' Award": "비평가상",
    "Critics' Choice in association with Apple Music": "비평가상",
    "Ensemble/Orchestral Album of the Year": "올해의 앙상블·오케스트라 앨범",
    "Female of the Year": "올해의 여성 아티스트",
    "Male of the Year": "올해의 남성 아티스트",
    "Instrumentalist of the Year": "올해의 기악 연주자",
    "Newcomer Award": "올해의 신인상",
}
CATEGORY_KO_BY_KEY: dict[str, dict[str, str]] = {
    "echo": GERMAN_CATEGORY_KO,
    "opus": GERMAN_CATEGORY_KO,
    "gramophone": GRAMOPHONE_CATEGORY_KO,
    "classic_brit": BRIT_CATEGORY_KO,
}
# 기존 줄이 부문을 영어로 적는 상: 따옴표만 맞춘다
ENGLISH_CATEGORY_KEYS = {"rps", "intl_opera"}


def category_ko(key: str, src: str | None) -> str | None:
    if src is None:
        return None
    if key in ENGLISH_CATEGORY_KEYS:
        return src.replace("\u2019", "'")
    return CATEGORY_KO_BY_KEY.get(key, {}).get(src) or CATEGORY_KO.get(src, src)


# 남는 줄의 부문 표기를 새 줄 표기에 맞춘다: (묶음 키, 옛 부문) → 새 부문
KEPT_CATEGORY: dict[tuple[str, str], str] = {
    ("grammy", "최우수 클래식 솔로 보컬 앨범"): "최우수 클래식 보컬 솔로",
    ("gramophone", "올해의 레코딩"): "올해의 음반",
    ("gramophone", "올해의 음반상 / 기악 부문"): "올해의 음반 / 기악 부문",
    ("echo", "올해의 젊은 아티스트"): "올해의 신인",
    ("echo", "Instrumentalist of the Year"): "올해의 기악 솔로",
    ("opus", "올해의 독주 음반 (피아노)"): "올해의 독주 음반",
    ("victoires", "올해의 신인상"): "올해의 신인상 (기악)",
    ("victoires", "올해의 아티스트"): "올해의 성악가",
    ("menuhin", "Senior Division"): "Violin (Senior)",
}


def kept_category(key: str | None, year: str, category: str | None) -> str | None:
    """남는 줄 부문의 새 표기. 그래미 「최우수 기악 솔로」는 2012 부문 개편 전후로 나뉜다."""
    if key is None or category is None:
        return category
    if key == "grammy" and category == "최우수 기악 솔로":
        return "최우수 기악 솔로 퍼포먼스" if int(year[:4]) < 2012 else "최우수 클래식 기악 솔로"
    return KEPT_CATEGORY.get((key, category), category)
