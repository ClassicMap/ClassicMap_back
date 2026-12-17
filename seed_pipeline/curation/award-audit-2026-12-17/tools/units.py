"""위키텍스트를 「단위」(표의 한 줄, 목록 한 줄)로 나누고 각 단위에 연도를 붙인다.

- 표: `|-` 로 나뉜 한 줄이 한 단위.
  첫 칸에 연도가 있으면 그 해, 없으면 앞 줄의 해(rowspan)를 이어 쓴다.
- 목록·문단: 줄 하나가 한 단위. 제목(== 2006 ==)이나 줄 앞의 연도를 쓴다.
- 그래미 표의 역할: 배경색 FAEB86 줄은 수상, 같은 표의 다른 줄은 후보.
  그 색이 없는 표는 `*` 글머리 줄이 후보, 나머지가 수상.
"""

import re
import unicodedata
from dataclasses import dataclass, field

YEAR = re.compile(r"(?<!\d)(1[89]\d\d|20[0-3]\d)(?!\d)")


@dataclass
class Unit:
    page: str
    url: str
    year: int | None
    text: str
    role: str  # winner | nominee | text
    lines: list[str] = field(default_factory=list)


def fold(s: str) -> str:
    s = unicodedata.normalize("NFKD", s)
    s = "".join(ch for ch in s if not unicodedata.combining(ch))
    return s.lower().replace("ł", "l").replace("ø", "o").replace("đ", "d")


def plain(s: str) -> str:
    s = re.sub(r"<ref[^>]*/>", "", s)
    s = re.sub(r"<ref[^>]*>.*?</ref>", "", s, flags=re.S)
    s = re.sub(r"\[\[(?:[^|\]]*\|)?([^\]]*)\]\]", r"\1", s)
    s = re.sub(r"'''?", "", s)
    s = re.sub(r"<[^>]+>", " ", s)
    s = re.sub(r"\s+", " ", s)
    return s.strip()


def first_cell_year(row_lines: list[str]) -> int | None:
    for ln in row_lines:
        t = ln.strip()
        if not t or t.startswith("|-"):
            continue
        if t.startswith("!") or t.startswith("|"):
            body = re.sub(r"<ref.*", "", t)
            # 링크 표시 글자([[...|2012]])나 맨 글자에서 연도
            m = re.search(
                r"\|\s*(?:\[\[[^\]|]*\|)?\s*(?:[IVXL]+\s*(?:&nbsp;|\s)*\()?(1[89]\d\d|20[0-3]\d)",
                "|" + body.lstrip("!|"),
            )
            if m:
                return int(m.group(1))
            return None
        return None
    return None


def split_units(page: str, url: str, content: str) -> list[Unit]:
    units: list[Unit] = []
    lines = content.split("\n")
    heading_year: int | None = None
    heading_level = 0
    list_year: int | None = None
    section = ""
    in_table = 0
    row: list[str] = []
    table_rows: list[list[str]] = []

    def flush_table() -> None:
        nonlocal table_rows
        if column_year_table(table_rows):
            table_rows = []
            return
        carried: int | None = heading_year
        has_gold = any(
            "FAEB86" in "".join(r[:1]) or any("FAEB86" in x for x in r[:1]) for r in table_rows
        )
        for r in table_rows:
            y = first_cell_year(r)
            if y is not None:
                carried = y
            text = "\n".join(r)
            if has_gold:
                role = "winner" if "FAEB86" in (r[0] if r else "") else "nominee"
                units.append(Unit(page, url, carried, plain(text), role, r))
            else:
                win = [x for x in r if not x.strip().startswith("*")]
                nom = [x for x in r if x.strip().startswith("*")]
                units.append(
                    Unit(
                        page,
                        url,
                        carried,
                        (f"[{plain(section)}] " if section else "") + plain("\n".join(win)),
                        "winner",
                        win,
                    )
                )
                for x in nom:
                    units.append(Unit(page, url, carried, plain(x), "nominee", [x]))
        table_rows = []

    def column_year_table(rows: list[list[str]]) -> bool:
        """머리 줄이 「! 부문 !! 2016 !! 2017 …」 인 표: 칸마다 그 열의 해를 붙인 단위를 만든다."""
        header = next((r for r in rows if any(x.strip().startswith("!") for x in r)), None)
        if not header:
            return False
        head = " ".join(x.strip() for x in header if x.strip().startswith("!"))
        head = re.sub(r"<ref.*?(</ref>|/>)", "", head)
        cells = [c.strip() for c in re.split(r"!!|^!", head) if c.strip()]
        years = [
            int(m.group(1)) if (m := re.match(r"(1[89]\d\d|20[0-3]\d)", c)) else None for c in cells
        ]
        if sum(1 for y in years if y) < 2:
            return False
        for r in rows:
            if r is header:
                continue
            body = " ".join(
                x.strip() for x in r if x.strip().startswith("|") and not x.strip().startswith("|-")
            )
            if not body:
                continue
            parts = [c.strip() for c in re.split(r"\|\|", body.lstrip("|"))]
            label = plain(parts[0]) if parts else ""
            for i, cell in enumerate(parts[1:], start=1):
                y = years[i] if i < len(years) else None
                t = plain(cell)
                if t and t != "-" and "center|-" not in cell:
                    units.append(Unit(page, url, y, f"{label}: {t}", "winner", [cell]))
        return True

    for ln in lines:
        s = ln.strip()
        if s.startswith("{|"):
            in_table += 1
            row = [ln]
            continue
        if in_table:
            if s.startswith("|}"):
                in_table -= 1
                if row:
                    table_rows.append(row)
                row = []
                if in_table == 0:
                    flush_table()
                continue
            if s.startswith("|-"):
                if row:
                    table_rows.append(row)
                row = [ln]
            else:
                row.append(ln)
            continue
        m = re.match(r"^(=+)\s*(.*?)\s*=+\s*$", s)
        if m:
            ym = YEAR.search(m.group(2))
            level = len(m.group(1))
            if ym:
                heading_year, heading_level = int(ym.group(1)), level
            elif heading_year is None or level <= heading_level:
                # 연도 없는 하위 제목(=== 피아노 ===)은 위 제목의 해를 이어 쓴다
                heading_year, heading_level = None, level
            list_year = None
            section = m.group(2)
            continue
        if not s:
            continue
        ym = re.match(r"^[*#:;]*\s*'*\[*(1[89]\d\d|20[0-3]\d)", s)
        if ym:
            y: int | None = int(ym.group(1))
            list_year = y
        elif s.startswith("**") or s.startswith("*:"):
            # 「* 2004:」 아래 「** 이름」 처럼 한 단계 위 목록의 해를 잇는다
            y = list_year if list_year is not None else heading_year
        else:
            y = heading_year
        text = f"[{plain(section)}] {plain(s)}" if section else plain(s)
        units.append(Unit(page, url, y, text, "text", [ln]))
    return units
