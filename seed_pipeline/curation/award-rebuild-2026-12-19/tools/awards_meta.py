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
