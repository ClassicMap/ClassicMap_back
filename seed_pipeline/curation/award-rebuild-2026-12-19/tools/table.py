"""위키텍스트 표를 칸 격자로 푼다(rowspan·colspan 반영).

각 표는 머리 칸 목록과 줄 목록을 돌려준다. 줄은 열 번호 → 칸 글(위키텍스트 그대로)이다.
칸이 여러 줄에 걸치면(rowspan) 아래 줄의 같은 열에도 같은 칸을 넣는다.
머리 칸이 아닌 줄에서도 「! 2015」 처럼 줄 머리로 쓴 칸은 일반 칸과 같이 다룬다.
"""

import re
from dataclasses import dataclass, field


@dataclass
class Cell:
    text: str
    header: bool
    style: str


@dataclass
class Table:
    section: str
    caption: str
    header: list[str]
    rows: list[dict[int, Cell]] = field(default_factory=list)
    row_style: list[str] = field(default_factory=list)


def split_top(s: str, sep: str) -> list[str]:
    """[[ ]]·{{ }} 바깥의 sep 로만 자른다."""
    out: list[str] = []
    depth_sq = depth_br = 0
    i = start = 0
    while i < len(s):
        if s.startswith("[[", i):
            depth_sq += 1
            i += 2
            continue
        if s.startswith("]]", i):
            depth_sq = max(0, depth_sq - 1)
            i += 2
            continue
        if s.startswith("{{", i):
            depth_br += 1
            i += 2
            continue
        if s.startswith("}}", i):
            depth_br = max(0, depth_br - 1)
            i += 2
            continue
        if depth_sq == 0 and depth_br == 0 and s.startswith(sep, i):
            out.append(s[start:i])
            i += len(sep)
            start = i
            continue
        i += 1
    out.append(s[start:])
    return out


def cell_parts(raw: str) -> tuple[str, str]:
    """「style=… | 글」 → (속성, 글). 속성 칸이 없으면 ('', 글)."""
    parts = split_top(raw, "|")
    if len(parts) >= 2 and re.search(
        r"\b(rowspan|colspan|style|align|bgcolor|class|scope|width|data-sort-value)\s*=", parts[0]
    ):
        return parts[0], "|".join(parts[1:])
    return "", raw


def span(attr: str, name: str) -> int:
    m = re.search(name + r'\s*=\s*"?\s*(\d+)', attr)
    return max(1, int(m.group(1))) if m else 1


RawRow = tuple[str, list[tuple[bool, str]]]


def parse_tables(content: str) -> list[Table]:
    tables: list[Table] = []
    # 표 안의 표도 있으므로 쌓아 둔다: (표, 지금 줄 속성, 지금 줄 칸들, 끝난 줄들)
    stack: list[tuple[Table, str, list[tuple[bool, str]], list[RawRow]]] = []
    section = ""
    for ln in content.split("\n"):
        s = ln.strip()
        if not stack:
            m = re.match(r"^(=+)\s*(.*?)\s*=+\s*$", s)
            if m:
                section = m.group(2)
        if s.startswith("{|"):
            stack.append((Table(section, "", []), "", [], []))
            continue
        if not stack:
            continue
        table, attr, cur, done = stack[-1]
        if s.startswith("|}"):
            if cur:
                done.append((attr, cur))
            stack.pop()
            build(table, done)
            tables.append(table)
            continue
        if s.startswith("|+"):
            table.caption = s[2:].strip()
            continue
        if s.startswith("|-"):
            if cur:
                done.append((attr, cur))
            stack[-1] = (table, s, [], done)
            continue
        if s.startswith("!") or s.startswith("|"):
            is_head = s.startswith("!")
            body = s[1:]
            pieces = split_top(body, "!!" if is_head else "||")
            if is_head and len(pieces) == 1:
                pieces = split_top(body, "||")
            cur.extend((is_head, p) for p in pieces)
            continue
        if cur:
            head, txt = cur[-1]
            cur[-1] = (head, txt + "\n" + ln)
    return tables


def build(table: Table, raw_rows: list[RawRow]) -> None:
    pending: dict[int, tuple[int, Cell]] = {}
    for attr_line, raw in raw_rows:
        row: dict[int, Cell] = {}
        col = 0
        cells = list(raw)
        while cells or any(c >= col for c in pending):
            if col in pending:
                left, cell = pending[col]
                row[col] = cell
                if left > 1:
                    pending[col] = (left - 1, cell)
                else:
                    del pending[col]
                col += 1
                continue
            if not cells:
                break
            head, txt = cells.pop(0)
            attr, body = cell_parts(txt)
            cell = Cell(body.strip(), head, attr)
            rs, cs = span(attr, "rowspan"), span(attr, "colspan")
            for k in range(cs):
                row[col + k] = cell
                if rs > 1:
                    pending[col + k] = (rs - 1, cell)
            col += cs
        if not table.header and row and all(c.header for c in row.values()):
            table.header = [row[i].text if i in row else "" for i in range(max(row) + 1)]
            continue
        table.rows.append(row)
        table.row_style.append(attr_line)
