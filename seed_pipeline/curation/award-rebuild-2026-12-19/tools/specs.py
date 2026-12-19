"""문서별 뽑기 설정: 어느 표·칸이 수상자이고 해·순위·부문을 어디서 읽는지.

kind="grid": parse_tables 로 푼 표.
  section/header 로 표를 고르고, winner_col(머리 글 정규식) 칸의 링크만 수상자로 본다.
  gold=True 면 금색(FAEB86) 줄만 수상, 나머지는 후보(넣지 않음).
  rank_cols 가 있으면 열 번호 → 순위로 읽는다(해-순위 표).
kind="units": 목록·문단 한 줄씩. 표 줄은 건너뛴다.
"""

import re
from collections.abc import Callable
from dataclasses import dataclass, field

from table import Cell


@dataclass
class Spec:
    key: str
    lang: str
    title: str
    kind: str
    section: str | None = None
    header: str | None = None
    winner_col: str | None = None
    year_col: str | None = None
    year_from_row: bool = False
    year_header: bool = False
    rank_from_header: bool = False
    rank_bold: bool = False
    category_from_section: bool = False
    all_links: bool = False
    dash: bool = False
    pipe: bool = False
    year_in_line: bool = False
    year: int | None = None
    gold: bool = False
    rank_cols: dict[int, str] = field(default_factory=dict)
    ranking: str | None = "Winner"
    category: str | None = None
    category_of: Callable[[str, dict[int, Cell]], str | None] | None = None
    rank_of_row: Callable[[dict[int, Cell]], str | None] | None = None
    rank_of_text: Callable[[str], str | None] | None = None
    category_of_text: Callable[[str, str], str | None] | None = None
    # 「''Violoncello''」 처럼 목록 앞 기울임 한 줄이 부문(제목이 바뀌면 지운다). 원문 → 저장 값
    italic_category: dict[str, str | None] = field(default_factory=dict)
    skip_line: str | None = None
    # 음반·작품명(notes): 표의 작품 칸(머리 글 정규식) / 칸 글을 이 구분자로 나눈 뒤쪽 /
    # 줄 끝 「(…''작품''…)」 괄호
    work_col: str | None = None
    work_split: str | None = None
    paren_work: bool = False


GRAMMY = "Grammy Award for "
GRAMMY_PAGES: list[tuple[str, str]] = [
    ("Best Orchestral Performance", "최우수 오케스트라 퍼포먼스"),
    ("Best Chamber Music Performance", "최우수 실내악 퍼포먼스"),
    ("Best Chamber Music/Small Ensemble Performance", "최우수 실내악 퍼포먼스"),
    ("Best Choral Performance", "최우수 합창 퍼포먼스"),
    ("Best Classical Album", "최우수 클래식 앨범"),
    ("Best Classical Instrumental Solo", "최우수 클래식 기악 솔로"),
    ("Best Classical Solo Vocal Album", "최우수 클래식 보컬 솔로"),
    # 협연 있음·없음 두 부문은 기존 줄 표기(「최우수 기악 솔로 퍼포먼스」)로 합친다.
    # 같은 해 두 부문 수상은 notes(음반)로 갈린다.
    ("Best Instrumental Soloist Performance (without orchestra)", "최우수 기악 솔로 퍼포먼스"),
    ("Best Instrumental Soloist(s) Performance (with orchestra)", "최우수 기악 솔로 퍼포먼스"),
    # 1967~71·1987 에는 협연 있음·없음이 한 부문이었다
    (
        "Best Classical Performance \u2013 Instrumental Soloist or Soloists "
        "(with or without orchestra)",
        "최우수 기악 솔로 퍼포먼스",
    ),
    ("Best Opera Recording", "최우수 오페라 레코딩"),
]

SPECS: list[Spec] = [
    Spec(
        "grammy",
        "en",
        GRAMMY + title,
        "grid",
        header=r"^Year",
        winner_col=r"^(Winner|Recipient|Artist)",
        year_col=r"^Year",
        work_col=r"^(Title|Work|Recording)",
        gold=True,
        category=ko,
    )
    for title, ko in GRAMMY_PAGES
]


# 사람이 아니라 엔지니어·레이블·판매점에 주는 부문(프로듀서를 빼는 것과 같은 이유)
GRAMOPHONE_NOT_PERFORMER = re.compile(r"engineering|label of the year|retailer", re.I)


def gramophone_category(label: str, row: dict[int, Cell]) -> str | None:
    """부문 이름은 영어 그대로 두고(build 가 한국어로 바꿈), 사람이 아닌 부문은 뺀다."""
    return None if GRAMOPHONE_NOT_PERFORMER.search(label) else label


SPECS.append(
    Spec(
        "gramophone",
        "en",
        "Gramophone Classical Music Awards",
        "grid",
        header=r"^Category",
        year_header=True,
        category_of=gramophone_category,
        work_split=" \u2013 ",
    )
)


def rank_text(s: str) -> str | None:
    s = s.lower()
    table = [
        (
            r"1st|first|gold|1\.\s*pr|1er|premier|winner|перв|1위|1등|^\W*1\W*$",
            "1st Prize / Winner",
        ),
        (r"2nd|second|silver|2\.\s*pr|deuxième|втор|2위|2등|^\W*2\W*$", "2nd Prize"),
        (r"3rd|third|bronze|3\.\s*pr|troisième|трет|3위|3등|^\W*3\W*$", "3rd Prize"),
        (r"4th|fourth|4\.\s*pr|четв|4위|^\W*4\W*$", "4th Prize"),
        (r"5th|fifth|5\.\s*pr|пят|5위|^\W*5\W*$", "5th Prize"),
        (r"6th|sixth|6\.\s*pr|шест|6위|^\W*6\W*$", "6th Prize"),
        # 서수 없는 대상은 1위로 바꾸지 않고 원문대로 둔다(비오티 1954 바렌보임)
        (r"grand prix", "Grand Prix"),
    ]
    for rx, out in table:
        if re.search(rx, s):
            return out
    return None


def row_rank(col: int) -> Callable[[dict[int, Cell]], str | None]:
    def f(row: dict[int, Cell]) -> str | None:
        return rank_text(row[col].text) if col in row else None

    return f


# 해-순위 표: 머리 칸 글(1st, First prize, Gold 등)로 순위를 읽는다
YEAR_RANK = r"^(Year|Edition|Год)"
SPECS += [
    Spec(
        "chopin",
        "en",
        "International Chopin Piano Competition",
        "grid",
        section="Prize winners",
        header=r"^Edition",
        year_col=r"^Edition",
        rank_from_header=True,
        category="Piano",
    ),
    Spec(
        "rubinstein",
        "en",
        "Arthur Rubinstein International Piano Master Competition",
        "grid",
        section="Winners",
        header=YEAR_RANK,
        year_col=r"^Year",
        rank_from_header=True,
        category="Piano",
    ),
    Spec(
        "cleveland",
        "en",
        "Cleveland International Piano Competition",
        "grid",
        header=YEAR_RANK,
        year_col=r"^Year",
        rank_from_header=True,
        category="Piano",
    ),
    Spec(
        "busoni",
        "en",
        "Ferruccio Busoni International Piano Competition",
        "grid",
        section="Winners",
        header=YEAR_RANK,
        year_col=r"^Year",
        rank_from_header=True,
        category="Piano",
    ),
    Spec(
        "enescu",
        "en",
        "George Enescu International Competition",
        "grid",
        header=YEAR_RANK,
        year_col=r"^Year",
        rank_from_header=True,
        category_from_section=True,
    ),
    Spec(
        "mahler_cond",
        "en",
        "Gustav Mahler Conducting Competition",
        "grid",
        section="Winners",
        header=YEAR_RANK,
        year_col=r"^Year",
        rank_from_header=True,
        category="Conducting",
    ),
    Spec(
        "indianapolis",
        "en",
        "International Violin Competition of Indianapolis",
        "grid",
        section="Past winners",
        header=YEAR_RANK,
        year_col=r"^Year",
        rank_from_header=True,
        category="Violin",
    ),
    Spec(
        "leeds",
        "en",
        "Leeds International Piano Competition",
        "grid",
        section="Prize winners",
        header=YEAR_RANK,
        year_col=r"^Year",
        rank_from_header=True,
        category="Piano",
    ),
    Spec(
        "qe",
        "en",
        "Queen Elisabeth Competition",
        "grid",
        header=YEAR_RANK,
        year_col=r"^Year",
        rank_from_header=True,
        category_from_section=True,
    ),
    Spec(
        "menuhin",
        "en",
        "Yehudi Menuhin International Competition for Young Violinists",
        "grid",
        header=YEAR_RANK,
        year_col=r"^Year",
        rank_from_header=True,
        category_of=lambda sec, row: f"Violin ({sec.split()[0]})",
    ),
    Spec(
        "tchaikovsky",
        "ru",
        "Международный конкурс имени П. И. Чайковского",
        "grid",
        header=YEAR_RANK,
        year_col=r"^Год",
        rank_from_header=True,
        category_from_section=True,
    ),
    Spec(
        "clara_haskil",
        "en",
        "Clara Haskil International Piano Competition",
        "grid",
        header=r"^Year",
        year_col=r"^Year",
        winner_col=r"^Winner",
        category="Piano",
        ranking="1st Prize / Winner",
    ),
    Spec(
        "paganini",
        "en",
        "Paganini Competition",
        "grid",
        section="Winners",
        header=r"^Year",
        year_col=r"^Year",
        winner_col=r"^Winner",
        category="Violin",
        ranking="1st Prize / Winner",
    ),
    Spec(
        "sibelius",
        "en",
        "International Jean Sibelius Violin Competition",
        "grid",
        section="Laureates",
        year_from_row=True,
        rank_cols={1: "1st Prize / Winner", 2: "2nd Prize", 3: "3rd Prize"},
        category="Violin",
    ),
    Spec(
        "cliburn",
        "en",
        "Van Cliburn International Piano Competition",
        "grid",
        section="Medalists",
        year_from_row=True,
        rank_cols={
            1: "Gold Medal / Winner",
            2: "Silver Medal / 2nd Prize",
            3: "Bronze Medal / 3rd Prize",
        },
        category="Piano",
    ),
    Spec(
        "sydney",
        "en",
        "Sydney International Piano Competition",
        "grid",
        header=r"Prize winners",
        year_col=r"^Year",
        winner_col=r"^Prize winners",
        rank_bold=True,
        category="Piano",
        ranking="1st Prize / Winner",
    ),
    Spec(
        "operalia",
        "en",
        "Operalia",
        "grid",
        header=r"^Year",
        year_col=r"^Year",
        winner_col=r"^Name",
        rank_of_row=row_rank(1),
        category="Voice",
    ),
    Spec(
        "bbc_young",
        "en",
        "BBC Young Musician",
        "grid",
        section="Classical Award",
        header=r"^Year",
        year_col=r"^Year",
        winner_col=r"^Name",
        category=None,
        ranking="Winner",
    ),
]

# 회차 문서(한 해): 첫 칸이 순위(금·은·동, 4th …), 해는 문서로 정해짐
for title, year, _col in [
    ("VI International Chopin Piano Competition", 1960, 2),
    ("VII International Chopin Piano Competition", 1965, 2),
    ("IX International Chopin Piano Competition", 1975, 1),
    ("XV International Chopin Piano Competition", 2005, 2),
    ("XVII International Chopin Piano Competition", 2015, 2),
    ("XVIII International Chopin Piano Competition", 2021, 2),
]:
    SPECS.append(
        Spec(
            "chopin",
            "en",
            title,
            "grid",
            section="Awards",
            header=r"^Prize",
            year=year,
            winner_col=r"^Winner",
            rank_of_row=row_rank(0),
            category="Piano",
        )
    )
for title, year in [
    ("Thirteenth Van Cliburn International Piano Competition", 2009),
    ("Fourteenth Van Cliburn International Piano Competition", 2013),
]:
    SPECS.append(
        Spec(
            "cliburn",
            "en",
            title,
            "grid",
            section="Awards",
            header=r"^(Award|Prize)",
            year=year,
            winner_col=r"^Winner",
            rank_of_row=row_rank(0),
            category="Piano",
        )
    )

SKIP_REFUSED = r"refused|declined|unawarded|not awarded|withdr"
for sp in SPECS:
    if sp.skip_line is None:
        sp.skip_line = SKIP_REFUSED

# 목록 줄로 된 콩쿠르
# 콩쿠르 줄 글에 적힌 부문(원문 그대로, 독일어는 같은 상 영어 문서의 부문 이름으로)
ARD_DE_CATEGORY: dict[str, str | None] = {
    "Klavier": "Piano",
    "Hauptpreise \u2013 Klavier": "Piano",
    "Klavierduo": "Piano Duo",
    "Klavier Duo": "Piano Duo",
    "Klavier-Duo": "Piano Duo",
    "Orgel": "Organ",
    "Cembalo": "Harpsichord",
    "Gesang": "Voice",
    "Gesang / Herren": "Voice",
    "Gesang / Damen": "Voice",
    "Gesang / Konzert, Lied": "Voice",
    "Gesang / Oper": "Voice",
    "Violine": "Violin",
    "Duo Violine und Klavier": "Violin Duo",
    "Duo Violoncello und Klavier": "Cello Duo",
    "Viola": "Viola",
    "Violoncello": "Cello",
    "Kontrabass": "Bass",
    "Flöte": "Flute",
    "Oboe": "Oboe",
    "Fagott": "Bassoon",
    "Klarinette": "Clarinet",
    "Saxophon": "Saxophone",
    "Trompete": "Trumpet",
    "Horn": "Horn",
    "Posaune": "Trombone",
    "Streichquartett": "String quartet",
    "Streichtrio": "String trio",
    "Klaviertrio": "Piano trio",
    "Bläserquintett": "Wind quintet",
    "Schlagzeug": "Percussion",
    "Harfe": "Harp",
    "Gitarre": "Guitar",
    "Blockflöte": "Recorder",
    "Klavierspiel vom Blatt": "Piano playing from the sheet",
    "Dirigieren": "Conducting",
    "Coronabedingt abgesagt": None,
}
# 「*1957 Piano Martha Argerich」·「*1997 Clarinet: Martin Fröst」
GENEVA_CATEGORY = re.compile(
    r"^[\s*]*\d{4}\s+(Vocal Quartet|String Quartet|Double Bass|Piano|Voice|Clarinet|"
    r"Composition|Cello|Viola|Flute|Oboe|Quartet|Organ|Guitar|Percussion|Trombone|Bassoon|"
    r"Conducting|Violin|Harp|Bass|Trumpet|Tuba)\b"
)
# 「* 1954: Van Cliburn, piano」
LEVENTRITT_CATEGORY = re.compile(r",\s*(piano|violin|cello)\b", re.I)
# 「* 1980: Piano: 1st …」
MONTREAL_CATEGORY = re.compile(r"^[\s*]*\d{4}:\s*(Piano|Violin|Voice)\s*:")


def line_category(rx: re.Pattern[str], text: str) -> str | None:
    m = rx.search(text)
    return m.group(1)[0].upper() + m.group(1)[1:] if m else None


SPECS += [
    Spec(
        "ard",
        "en",
        "ARD International Music Competition",
        "units",
        section=r"^(?!\d)",
        rank_of_text=rank_text,
        category_of_text=lambda sec, t: sec or None,
        skip_line=SKIP_REFUSED,
    ),
    Spec(
        "ard",
        "de",
        "Internationaler Musikwettbewerb der ARD",
        "units",
        section=r"^\d{4}$",
        rank_of_text=rank_text,
        italic_category=ARD_DE_CATEGORY,
        skip_line=SKIP_REFUSED,
    ),
    Spec(
        "geneva",
        "en",
        "Geneva International Music Competition",
        "units",
        section=r"1st prize winners",
        category_of_text=lambda sec, t: line_category(GENEVA_CATEGORY, t),
        ranking="1st Prize / Winner",
        skip_line=SKIP_REFUSED,
    ),
    Spec(
        "hamamatsu",
        "en",
        "Hamamatsu International Piano Competition",
        "units",
        section=r"Top prize winners",
        ranking="1st Prize / Winner",
        category="Piano",
        skip_line=SKIP_REFUSED,
    ),
    Spec(
        "leventritt",
        "en",
        "Leventritt Competition",
        "units",
        section=r"Award winners",
        ranking="Winner",
        category_of_text=lambda sec, t: line_category(LEVENTRITT_CATEGORY, t),
        skip_line=SKIP_REFUSED,
    ),
    Spec(
        "montreal",
        "en",
        "Montreal International Music Competition",
        "units",
        section=r"Main laureates",
        rank_of_text=rank_text,
        category_of_text=lambda sec, t: line_category(MONTREAL_CATEGORY, t),
        skip_line=SKIP_REFUSED,
    ),
    Spec(
        "viotti",
        "en",
        "Viotti International Music Competition",
        "units",
        section=r"^\d{4}$",
        rank_of_text=rank_text,
        category="Piano",  # 문서 표가 「Piano Winners」 하나뿐
        skip_line=SKIP_REFUSED,
    ),
    Spec(
        "flesch",
        "en",
        "Carl Flesch International Violin Competition",
        "units",
        section=r"^Winners$",
        ranking="1st Prize / Winner",
        category="Violin",
        skip_line=SKIP_REFUSED,
    ),
]


def section_category(sec: str, text: str) -> str | None:
    return sec or None


# 한 해에 한 명(또는 몇 명)이 받는 상: 「* 해: 이름, 이름」 줄의 링크 전부
SPECS += [
    Spec(
        "avery_fisher",
        "en",
        "Avery Fisher Prize",
        "units",
        section="List of winners",
        all_links=True,
    ),
    Spec(
        "karajan",
        "de",
        "Herbert-von-Karajan-Musikpreis",
        "units",
        section=r"Preisträger|Neuer",
        all_links=True,
    ),
    Spec(
        "rps",
        "en",
        "Royal Philharmonic Society Music Awards",
        "units",
        all_links=True,
        section=r"^(Instrumentalist|Singer|Vocalist|Conductor|Young Artist|Ensemble|Opera)",
        category_of_text=section_category,
    ),
    Spec(
        "edison",
        "en",
        "Edison Award",
        "units",
        section=r"^Oeuvreprijs$",
        all_links=True,
        category="평생 공로상",
    ),
    Spec(
        "victoires",
        "fr",
        "Victoires de la musique classique",
        "units",
        all_links=True,
        section=r"artiste|soliste|révélation|chef|ensemble|interprète",
        category_of_text=section_category,
    ),
    Spec(
        "frankfurt", "de", "Frankfurter Musikpreis", "units", section=r"Preisträger", all_links=True
    ),
    Spec(
        "gilmore",
        "en",
        "Gilmore Artist Award",
        "units",
        section=r"Previous winners",
        all_links=True,
    ),
    Spec(
        "gilmore_young",
        "en",
        "Gilmore Artist Award",
        "grid",
        section=r"Young Artist",
        header=r"^Year",
        year_col=r"^Year",
        winner_col=r"^Recipient",
    ),
    Spec(
        "opera_news",
        "en",
        "Opera News",
        "units",
        section=r"Opera News Awards",
        all_links=True,
        year_in_line=True,
    ),
    Spec("classic_brit", "en", "Classic Brit Awards", "units", section=r"^\d{4}$", dash=True),
    Spec(
        "sonning",
        "en",
        "Léonie Sonning Music Prize",
        "grid",
        section="Laureates",
        header=r"^Year",
        year_col=r"^Year",
        winner_col=r"^Laureate",
    ),
    Spec(
        "praemium",
        "en",
        "Praemium Imperiale",
        "grid",
        header=r"Music",
        year_col=r"^Year",
        winner_col=r"^Music",
        category="Music",
    ),
    Spec(
        "kennedy",
        "en",
        "Kennedy Center Honors",
        "grid",
        header=r"^Year",
        year_col=r"^Year",
        winner_col=r"^Honorees",
        ranking="Recipient",
    ),
    Spec(
        "suntory",
        "en",
        "Suntory Music Award",
        "grid",
        header=r"Recipient",
        year_col=r"^Year",
        winner_col=r"^Recipient",
    ),
    Spec(
        "intl_opera",
        "en",
        "International Opera Awards",
        "grid",
        header=r"Award",
        year_col=r"Year",
        winner_col=r"^Winner",
        category_of=lambda sec, row: plain_cell(row, 1),
    ),
    Spec(
        "olivier",
        "en",
        "Laurence Olivier Award for Outstanding Achievement in Opera",
        "grid",
        header=r"^Year",
        year_col=r"^Year",
        winner_col=r"^(Recipient|Nominee)",
        rank_bold=True,
    ),
    Spec(
        "grammy_lifetime",
        "en",
        "Grammy Lifetime Achievement Award",
        "grid",
        header=r"^Year",
        year_col=r"^Year",
        winner_col=r"^Recipient",
        category="평생 공로상",
        ranking="Recipient",
    ),
]


def plain_cell(row: dict[int, Cell], col: int) -> str | None:
    if col not in row:
        return None
    return re.sub(r"\[\[(?:[^|\]]*\|)?([^\]]*)\]\]", r"\1", row[col].text).strip() or None


# 국내 상(한국어 위키백과 수상자 목록)
SPECS += [
    Spec(
        "hoam",
        "ko",
        "호암 예술상",
        "units",
        section="역대 수상자",
        all_links=True,
        category="예술상",
    ),
    Spec(
        "daewon", "ko", "대원문화재단", "units", section="역대 수상자", pipe=True, year_in_line=True
    ),
]


# 독일 음반상(독일어 위키백과 수상자 목록). 작곡가·제작·엔지니어·교육 사업에 주는 부문은 뺀다.
# 연주자가 받는 부문만. 엔지니어(Audiophile·Innovative Audio-Produktion)·레이블(Editorische
# Leistung)·작곡가(Komponist·Filmmusik)·기관(Nachwuchsförderung·Nachhaltigkeit·School)·
# 성격이 섞인 Sonderpreise·Innovatives Hörerlebnis 는 뺀다.
ECHO_OPUS_SECTIONS = (
    r"^(Sänger|Sängerin|Instrumentalist|Dirigent|Ensemble|Nachwuchskünstler|Würdigung"
    r"|Konzerteinspielung|Kammermusik|Sinfonische|Operneinspielung|Chorwerk|Solistische"
    r"|Liedeinspielung|Welt-?[Ee]rsteinspielung|Einspielung des Jahres|Operetten|Bestseller"
    r"|Klassik ohne Grenzen|Live-Performance|Welt am Sonntag|Klassik-Musik-Video"
    r"|Musik-DVD|Audiovisuelle Musikproduktion|Videoclip|Klassik für Kinder"
    r"|Innovatives Konzert|Tournee|Neue Klassik)"
)


def section_of_table(sec: str, row: dict[int, Cell]) -> str | None:
    return sec or None


SPECS += [
    Spec(
        "opus",
        "de",
        "Liste der Opus-Klassik-Preisträger",
        "grid",
        section=ECHO_OPUS_SECTIONS,
        header=r"Jahr",
        year_col=r"^Jahr",
        winner_col=r"^Preisträger",
        work_col=r"^Werk",
        category_of=section_of_table,
    ),
    Spec(
        "echo",
        "de",
        "Liste der Echo-Klassik-Preisträger",
        "units",
        section=ECHO_OPUS_SECTIONS,
        all_links=True,
        paren_work=True,
        category_of_text=section_category,
    ),
]
