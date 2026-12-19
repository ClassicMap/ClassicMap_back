"""설정한 목록 문서에서 우리 연주자의 수상 줄을 뽑는다.

연주자는 칸 안 문서 링크 → (넘겨주기) → 위키데이터 QID → artists 로만 잇는다.
문서마다 어느 표·칸이 수상자이고 해·순위·부문을 어디서 읽는지 specs.py 에 적는다.
설정이 없는 문서·칸에서는 줄을 만들지 않는다.

사용: python3 -I tools/extract.py <rebuild 폴더> <출력 found.jsonl> <출력 misses.jsonl>
"""

import html
import json
import os
import re
import sys
from dataclasses import asdict, dataclass
from typing import Any

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from links import Link, extract
from resolve import NOT_SAME, title_index
from resolve import load_jsonl as load_artists_file
from specs import SPECS, Spec, rank_text
from table import Table, parse_tables, split_top
from units import YEAR, fold, plain, split_units
from wiki import safe_name

# 링크 바로 뒤가 이런 역할이면 수상자가 아니다(그래미 프로듀서·엔지니어·작곡가 등)
NOT_PERFORMER = re.compile(
    r"^[^\[\]{};]{0,6}[(,]\s*(?:co-)?(?:producer|engineer|mastering|composer|librettist|"
    r"arranger|album notes|surround|mixer|recording)"
    # 「[[바르토크]]: 현악 사중주」 처럼 링크 바로 뒤 쌍점은 작곡가(작품 이름 앞)
    r"|^\s*:",
    re.I,
)


@dataclass
class Found:
    key: str
    lang: str
    page: str
    url: str
    year: int | None
    artist_id: int
    qid: str
    category: str | None
    ranking: str | None
    quote: str
    rule: str
    link_title: str
    link_text: str
    note: str | None


@dataclass
class Miss:
    key: str
    lang: str
    page: str
    url: str
    year: int | None
    artist_id: int
    category: str | None
    ranking: str | None
    quote: str
    why: str


def instrument(section: str) -> str | None:
    s = plain(section).lower()
    for rx, out in (
        (r"piano|фортепиано|klavier|피아노", "Piano"),
        (r"violin|скрипка|violine|바이올린", "Violin"),
        (r"cello|виолончель|violoncello|첼로", "Cello"),
        (r"vocal|voice|singing|пение|gesang|성악", "Voice"),
    ):
        if re.search(rx, s):
            return out
    return None


RANK_LABEL = re.compile(
    r"(grand prix|\b\d\.\s*(?:prize|preis)e?s?|\b(?:1st|2nd|3rd|[4-9]th)(?:\s+prizes?)?|"
    r"\b(?:first|second|third|fourth|fifth|sixth)\s+prizes?|^\s*[*#]+\s*[1-6]\s*:)",
    re.I,
)


def name_chunk(s: str) -> str:
    """이름 덩어리: 맨 위 단계의 첫 「,」「(」 앞까지."""
    s = s.lstrip(" :–-")  # noqa: RUF001
    cut = len(s)
    for sep in (",", "("):
        parts = split_top(s, sep)
        if len(parts) > 1:
            cut = min(cut, len(parts[0]))
    return s[:cut]


MUSIC_SIGN = {"flat": "\u266d", "sharp": "\u266f", "natural": "\u266e"}
# 화면 글자로 다시 쓰는 틀. 여기 없는 틀이 notes 에 남으면 build 가 멈춘다.
NOTE_TEMPLATE = re.compile(r"\{\{\s*(abbr|music|ill|nowrap)\s*\|([^{}]*)\}\}", re.I)
WRAP_QUOTES = [('"', '"'), ("\u201c", "\u201d"), ("\u201e", "\u201c"), ("\u00ab", "\u00bb")]


def note_template(m: re.Match[str]) -> str:
    name = m.group(1).lower()
    args = [a.strip() for a in m.group(2).split("|")]
    if name == "music":
        return MUSIC_SIGN.get(args[0].lower(), m.group(0))
    if name == "ill":
        shown = [a[3:] for a in args if a.startswith("lt=")]
        return shown[0] if shown else args[0]
    return args[0]  # abbr(줄인 글자), nowrap


def unwrap_quotes(t: str) -> str:
    """notes 전체를 감싼 따옴표 한 쌍만 벗긴다(「"A" and "B"」 는 그대로)."""
    for a, b in WRAP_QUOTES:
        marks = t.count(a) if a == b else t.count(a) + t.count(b)
        if len(t) > 2 and t.startswith(a) and t.endswith(b) and marks == 2:
            return t[len(a) : -len(b)].strip()
    return t


def work_note(text: str) -> str | None:
    """음반·작품명 글: 위키 문법·틀·HTML 글자 이름을 걷어 한 줄로. 비면 None."""
    t = NOTE_TEMPLATE.sub(note_template, text)
    t = re.sub(r"&nbsp;|&#160;", " ", t)
    t = html.unescape(t)
    t = re.sub(r"\s+", " ", plain(t)).strip(" ,;:\u2013-*#")
    return unwrap_quotes(t)[:500] or None


# 음반 부문 줄의 괄호 가운데 작품이 아닌 것: 시대·갈래·형식 설명(「(Musik 19. Jahrhundert)」)
PAREN_NOT_WORK = re.compile(r"Jahrh|^(Musik|Oper|Vocal|Chor|Konzert|Dokumentation|Gesang)\b", re.I)
# 음반에 주는 부문(괄호가 작품). 사람에게 주는 부문(가수·기악·지휘·신인)의 괄호는 악기·역할이다.
RECORDING_SECTION = re.compile(
    r"einspielung|Bestseller|Klassik ohne Grenzen|Video|DVD|Kinder|Neue Klassik", re.I
)


def split_paren_work(text: str, recording: bool = False) -> tuple[str, str | None]:
    """「연주자, 연주자 (작곡가: ''작품'') (설명)」을 (연주자 부분, 작품 글)로 나눈다.

    연주자는 맨 위 단계의 첫 괄호 앞까지만 본다(괄호 안 작곡가 링크가 수상자로 잡히지 않게).
    줄이 괄호로 시작하면(「([[삼테너]]) …」) 그 괄호는 건너뛴다.
    작품 글은 「''」나 「:」가 든 첫 괄호. 「(Cello)」 같은 악기 괄호는 작품이 아니다.
    음반 부문(recording)이면 연주자 뒤 첫 괄호가 작품이다(시대 설명 괄호는 뺌).
    """
    groups: list[tuple[int, int]] = []
    depth = 0
    start = -1
    # 링크·틀 안 괄호(「[[Daniel Hope (Violinist)|…]]」)는 괄호로 보지 않는다
    inner_depth = 0
    i = 0
    while i < len(text):
        two = text[i : i + 2]
        if two in ("[[", "{{"):
            inner_depth += 1
            i += 2
            continue
        if two in ("]]", "}}") and inner_depth > 0:
            inner_depth -= 1
            i += 2
            continue
        ch = text[i]
        if inner_depth == 0 and ch == "(":
            if depth == 0:
                start = i
            depth += 1
        elif inner_depth == 0 and ch == ")" and depth > 0:
            depth -= 1
            if depth == 0:
                groups.append((start, i))
        i += 1
    lead = re.match(r"^[\s*#:]*", text)
    head = lead.end() if lead else 0
    cut = len(text)
    for a, _b in groups:
        if a > head and text[head:a].strip():
            cut = a
            break
    note = None
    for a, b in groups:
        inner = text[a + 1 : b]
        if "''" in inner or ":" in plain(inner):
            note = work_note(inner)
            break
        if recording and a >= cut and not PAREN_NOT_WORK.search(plain(inner).strip()):
            note = work_note(inner)
            break
    return text[:cut], note


def entries(cell: str) -> list[str]:
    """한 칸에 수상이 여러 개면(<br>, 줄바꿈) 나눈다."""
    return [e for e in re.split(r"<br\s*/?>|\n", cell, flags=re.I) if e.strip()]


def load_artists(root: str) -> list[dict[str, Any]]:
    return load_artists_file(os.path.join(root, "artists.jsonl"))


def year_of(text: str) -> int | None:
    m = YEAR.search(plain(text))
    return int(m.group(1)) if m else None


def performer_links(lang: str, text: str) -> list[Link]:
    out: list[Link] = []
    for link in extract(lang, text):
        tail = text[link.pos :]
        close = tail.find("]]") if tail.startswith("[[") else tail.find("}}")
        after = tail[close + 2 :] if close >= 0 else ""
        if NOT_PERFORMER.match(after):
            continue
        out.append(link)
    return out


def split_rule(text: str) -> list[str]:
    """칸 안 가로줄(「----」)로 나뉜 조각. 없으면 칸 하나."""
    parts = [p for p in re.split(r"^\s*-{4,}\s*$", text, flags=re.M) if p.strip()]
    return parts or [text]


def col_index(table: Table, pattern: str) -> list[int]:
    rx = re.compile(pattern, re.I)
    return [i for i, h in enumerate(table.header) if rx.search(plain(h))]


def gold(table: Table, i: int) -> bool:
    row = table.rows[i]
    return "FAEB86" in table.row_style[i].upper() or any(
        "FAEB86" in c.style.upper() for c in row.values()
    )


class Runner:
    def __init__(self, root: str) -> None:
        self.root = root
        self.idx, self.qid_artist = title_index(root)
        self.found: list[Found] = []
        self.misses: list[Miss] = []
        # 후보 찾기 전용 이름 목록(이름으로는 넣지 않는다): 접어 쓴 영어·한국어 이름 → artist_id
        self.names: list[tuple[re.Pattern[str], int]] = []
        for a in load_artists(root):
            if a["hidden_reason"]:
                continue
            for n in (a["english_name"], a["name"]):
                if n and len(n) >= 5:
                    rx = re.compile(r"(?<!\w)" + re.escape(fold(n)) + r"(?!\w)")
                    self.names.append((rx, int(a["id"])))

    def page(self, spec: Spec) -> dict[str, Any]:
        path = os.path.join(self.root, "raw", "wiki", spec.lang, safe_name(spec.title) + ".json")
        with open(path, encoding="utf-8") as f:
            page: dict[str, Any] = json.load(f)
        return page

    def emit(
        self,
        spec: Spec,
        page: dict[str, Any],
        links: list[Link],
        year: int | None,
        category: str | None,
        ranking: str | None,
        quote: str,
        rule: str,
        note: str | None = None,
    ) -> None:
        if spec.skip_line and re.search(spec.skip_line, plain(quote), re.I):
            # 거절·시상 안 함 같은 칸(「Unawarded after … refused it」)은 수상이 아니다
            return
        seen: set[int] = set()
        for link in links:
            q = self.idx.get((link.lang, link.title))
            if not q or (link.lang, link.text) in NOT_SAME:
                # 보이는 글이 딸린 단체 이름이면 잇지 않는다
                # (「[[보스턴 심포니|보스턴 심포니 체임버 플레이어스]]」)
                continue
            aid = self.qid_artist[q]
            if aid in seen:
                continue
            seen.add(aid)
            self.found.append(
                Found(
                    spec.key,
                    spec.lang,
                    page["title"],
                    page["url"],
                    year,
                    aid,
                    q,
                    category,
                    ranking,
                    plain(quote)[:400],
                    rule,
                    link.title,
                    link.text,
                    note,
                )
            )
        text = fold(plain(quote))
        for rx, aid in self.names:
            if aid not in seen and rx.search(text):
                seen.add(aid)
                self.misses.append(
                    Miss(
                        spec.key,
                        spec.lang,
                        page["title"],
                        page["url"],
                        year,
                        aid,
                        category,
                        ranking,
                        plain(quote)[:400],
                        "이름만 맞음(문서 링크로 못 이음)",
                    )
                )

    def run(self, spec: Spec) -> None:
        page = self.page(spec)
        if spec.kind == "grid":
            self.grid(spec, page)
        elif spec.kind == "units":
            self.units(spec, page)
        else:
            raise ValueError(spec.kind)

    def grid(self, spec: Spec, page: dict[str, Any]) -> None:
        for t in parse_tables(page["content"]):
            if spec.section and not re.search(spec.section, plain(t.section), re.I):
                continue
            if spec.header and not re.search(
                spec.header, " | ".join(plain(h) for h in t.header), re.I
            ):
                continue
            win_cols = col_index(t, spec.winner_col) if spec.winner_col else []
            year_cols = col_index(t, spec.year_col) if spec.year_col else []
            work_cols = col_index(t, spec.work_col) if spec.work_col else []
            if spec.year_header:
                self.year_header_table(spec, page, t)
                continue
            has_gold = spec.gold and any(gold(t, i) for i in range(len(t.rows)))
            for i, row in enumerate(t.rows):
                if has_gold and not gold(t, i):
                    continue
                year = spec.year
                if year is None and year_cols and year_cols[0] in row:
                    year = year_of(row[year_cols[0]].text)
                if year is None and spec.year_from_row:
                    year = year_of(row[min(row)].text) if row else None
                category = spec.category_of(t.section, row) if spec.category_of else spec.category
                if spec.category_from_section:
                    category = instrument(t.section) or category
                if spec.rank_from_header:
                    for col, cell in row.items():
                        h = t.header[col] if col < len(t.header) else ""
                        rank = rank_text(plain(h)) if col not in year_cols else None
                        if rank:
                            self.emit(
                                spec,
                                page,
                                performer_links(spec.lang, cell.text),
                                year,
                                category,
                                rank,
                                cell.text,
                                "rank_header",
                            )
                    continue
                if spec.rank_bold:
                    for c in win_cols:
                        if c in row and "'''" in row[c].text:
                            bold = re.findall(r"\'\'\'(.*?)\'\'\'", row[c].text, re.S)
                            self.emit(
                                spec,
                                page,
                                [x for b in bold for x in performer_links(spec.lang, b)],
                                year,
                                category,
                                spec.ranking,
                                row[c].text,
                                "bold",
                            )
                    continue
                if spec.rank_cols:
                    for col, rank in spec.rank_cols.items():
                        if col in row:
                            self.emit(
                                spec,
                                page,
                                performer_links(spec.lang, row[col].text),
                                year,
                                category,
                                rank,
                                row[col].text,
                                "rank_col",
                            )
                    continue
                cols = win_cols or [c for c in row if c not in year_cols]
                ranking = spec.ranking
                if spec.rank_of_row:
                    ranking = spec.rank_of_row(row)
                    if ranking is None:
                        continue
                work = row[work_cols[0]].text if work_cols and work_cols[0] in row else None
                works = split_rule(work) if work else []
                for c in cols:
                    if c not in row:
                        continue
                    who = split_rule(row[c].text)
                    if len(works) > 1:
                        # 「----」 로 나뉜 공동 수상(그래미 1984 오페라): 사람마다 자기 작품만
                        if len(who) != len(works):
                            raise ValueError(f"{page['title']} {year}: 수상자·작품 조각 수 다름")
                        pairs = list(zip(who, works, strict=True))
                    else:
                        pairs = [(row[c].text, work or "")]
                    for w, k in pairs:
                        self.emit(
                            spec,
                            page,
                            performer_links(spec.lang, w),
                            year,
                            category,
                            ranking,
                            w,
                            "winner_col",
                            work_note(k) if k else None,
                        )

    def year_header_table(self, spec: Spec, page: dict[str, Any], t: Table) -> None:
        """머리 줄이 「부문 | 1977 | 1978 …」 인 표: 칸마다 그 열의 해, 첫 칸이 부문."""
        years = [year_of(h) for h in t.header]
        for row in t.rows:
            if 0 not in row:
                continue
            label = plain(row[0].text)
            category = spec.category_of(label, row) if spec.category_of else label
            if category is None:
                continue  # 사람이 아닌 부문(엔지니어·레이블 등)
            for c, cell in row.items():
                if c == 0 or c >= len(years) or years[c] is None:
                    continue
                if spec.skip_line and re.search(spec.skip_line, plain(cell.text), re.I):
                    continue
                if not spec.work_split:
                    links = performer_links(spec.lang, cell.text)
                    self.emit(
                        spec,
                        page,
                        links,
                        years[c],
                        category,
                        spec.ranking,
                        cell.text,
                        "year_header",
                    )
                    continue
                # 「연주자 (줄표) 작곡가: 작품」: 줄표 앞 링크만 수상자, 뒤는 notes
                for e in entries(cell.text):
                    parts = split_top(e, spec.work_split)
                    who = performer_links(spec.lang, parts[0])
                    rest = parts[1:]
                    if len(rest) >= 2 and re.fullmatch(r"solo(?:ists?)?", plain(rest[-1]), re.I):
                        # 「지휘자 - 작품; [[독주자]] - solo」: 독주자도 수상자, notes 는 작품만
                        pieces = split_top(spec.work_split.join(rest[:-1]), ";")
                        if len(pieces) >= 2:
                            who += performer_links(spec.lang, pieces[-1])
                            rest = [";".join(pieces[:-1])]
                    note = work_note(spec.work_split.join(rest)) if rest else None
                    self.emit(
                        spec,
                        page,
                        who,
                        years[c],
                        category,
                        spec.ranking,
                        e,
                        "year_header",
                        note,
                    )

    def units(self, spec: Spec, page: dict[str, Any]) -> None:
        """목록 한 줄. 줄을 「;」 로 나눈 조각마다 순위 표시(1st, 2. Preis …)를 읽고,
        그 표시 바로 뒤 이름 덩어리(첫 「,」「(」 앞까지)의 링크만 수상자로 본다.
        특별상 후원 악단 같은 같은 줄의 다른 링크를 수상자로 읽지 않기 위해서다."""
        italic: tuple[str, str | None] = ("", None)  # (제목, 부문)
        for u in split_units(page["title"], page["url"], page["content"]):
            text = "\n".join(u.lines)
            if text.lstrip().startswith(("{|", "|", "!")):
                continue
            sec = u.text[1 : u.text.find("]")] if u.text.startswith("[") else ""
            if spec.section and not re.search(spec.section, sec, re.I):
                continue
            if spec.italic_category:
                # 「''Orgel'' (Quelle: <ref>…」 처럼 뒤에 출처가 붙기도 한다
                m = re.match(r"\s*''([^']+)''\s*(?:$|\(Quelle|<ref)", text)
                if m:
                    if m.group(1) not in spec.italic_category:
                        raise ValueError(f"{page['title']}: 대응표에 없는 부문 {m.group(1)!r}")
                    italic = (sec, spec.italic_category[m.group(1)])
                    continue
                if italic[0] != sec:
                    italic = (sec, None)
            if spec.skip_line and re.search(spec.skip_line, plain(text), re.I):
                continue
            year = spec.year if spec.year is not None else u.year
            if spec.year_in_line:
                year = year_of(text)
            if year is None:
                continue
            category = (
                spec.category_of_text(sec, plain(text)) if spec.category_of_text else spec.category
            )
            if spec.italic_category:
                category = italic[1]
            if spec.all_links:
                # 수상자 목록 줄(「* 1975: 페라이아, 해럴」): 해·순번 머리를 떼고 줄의 링크 전부
                body = re.sub(
                    r"^[\s*#:]*(?:\d+(?:st|nd|rd|th)(?:\{\{[^{}]*\}\}|[\s:–—-])*)?(?:\d{4}[\s:–—-]*)?",  # noqa: RUF001
                    "",
                    text,
                )
                if not spec.paren_work:
                    self.emit(
                        spec,
                        page,
                        performer_links(spec.lang, body),
                        year,
                        category,
                        spec.ranking,
                        text,
                        "unit_all",
                    )
                    continue
                for e in entries(body):
                    who, note = split_paren_work(e, bool(RECORDING_SECTION.search(sec)))
                    self.emit(
                        spec,
                        page,
                        performer_links(spec.lang, who),
                        year,
                        category,
                        spec.ranking,
                        e,
                        "unit_all",
                        note,
                    )
                continue
            if spec.pipe:
                # 「* 제6회 대원음악상(2011) 대상: [[서울시향]] | 신인상: [[조성진]](피아노)」
                for seg in split_top(text, " | "):
                    m = re.match(
                        r"^[\s*]*(?:제\d+회[^:]*?\(\d{4}\)\s*)?([^:\[]+):\s*(.*)$", seg, re.S
                    )
                    if not m:
                        continue
                    label = m.group(1).strip()
                    self.emit(
                        spec,
                        page,
                        performer_links(spec.lang, m.group(2)),
                        year,
                        label,
                        spec.ranking,
                        seg,
                        "unit_pipe",
                    )
                continue
            if spec.dash:
                # 「* 부문 - 연주자 - 작품」(가운데 줄표): 첫 조각이 부문, 둘째 조각만 수상자
                parts = split_top(re.sub(r"^[\s*#]*", "", text), " \u2013 ")
                if len(parts) < 2:
                    continue
                cat = plain(parts[0])
                if spec.category_of_text:
                    cat = spec.category_of_text(cat, plain(text)) or ""
                if not cat:
                    continue
                self.emit(
                    spec,
                    page,
                    performer_links(spec.lang, parts[1]),
                    year,
                    cat,
                    spec.ranking,
                    text,
                    "unit_dash",
                    work_note(" \u2013 ".join(parts[2:])) if len(parts) > 2 else None,
                )
                continue
            for seg in split_top(text, ";"):
                if spec.rank_of_text:
                    m = RANK_LABEL.search(seg)
                    if not m:
                        continue
                    ranking = spec.rank_of_text(m.group(0))
                    rest = seg[m.end() :]
                else:
                    ranking = spec.ranking
                    rest = re.sub(r"^[\s*#:]*(?:\[\[[^\]]*\]\]|\d{4})?[\s:–-]*", "", seg)  # noqa: RUF001
                if ranking is None:
                    continue
                chunk = name_chunk(rest)
                self.emit(
                    spec,
                    page,
                    performer_links(spec.lang, chunk),
                    year,
                    category,
                    ranking,
                    seg,
                    "unit",
                )


def main() -> None:
    root, out_found, out_miss = sys.argv[1], sys.argv[2], sys.argv[3]
    r = Runner(root)
    for spec in SPECS:
        r.run(spec)
    with open(out_found, "w", encoding="utf-8") as f:
        for x in r.found:
            f.write(json.dumps(asdict(x), ensure_ascii=False, sort_keys=True) + "\n")
    with open(out_miss, "w", encoding="utf-8") as f:
        for m in r.misses:
            f.write(json.dumps(asdict(m), ensure_ascii=False, sort_keys=True) + "\n")
    print("found", len(r.found))


if __name__ == "__main__":
    main()
