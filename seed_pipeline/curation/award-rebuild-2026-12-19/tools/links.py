"""위키텍스트 단위에서 문서 링크 대상을 뽑는다(이름 매칭 없이 링크→QID 로 잇기 위해).

- [[대상|글]], [[대상]] — 파일·분류 링크는 뺀다.
- [[:fr:대상]] 같은 다른 언어 링크는 그 언어 문서로 본다.
- {{sortname|이름|성|대상}} — 셋째 칸이 없으면 「이름 성」.
- {{ill|대상|de|독일어 제목}} / {{interlanguage link|…}} — 그 언어 제목도 함께 본다.
"""

import re
from dataclasses import dataclass

SKIP = re.compile(
    r"^(file|image|category|파일|그림|분류|datei|kategorie|fichier|catégorie|файл|категория|wikt|wiktionary|commons|s|q|d):",
    re.I,
)
LANGS = {
    "en",
    "ko",
    "de",
    "fr",
    "ru",
    "it",
    "es",
    "pl",
    "ja",
    "nl",
    "cs",
    "hu",
    "sv",
    "no",
    "fi",
    "da",
    "pt",
    "zh",
    "uk",
}


@dataclass(frozen=True)
class Link:
    lang: str
    title: str
    text: str
    pos: int


def norm_title(t: str) -> str:
    t = t.split("#", 1)[0].replace("_", " ").strip()
    t = re.sub(r"\s+", " ", t)
    return t[:1].upper() + t[1:] if t else t


def extract(lang: str, text: str) -> list[Link]:
    out: list[Link] = []
    for m in re.finditer(r"\[\[([^\[\]|]+)(?:\|([^\[\]]*))?\]\]", text):
        target, shown = m.group(1).strip(), (m.group(2) or m.group(1)).strip()
        tl = lang
        mm = re.match(r"^:?([a-z]{2,3}):(.+)$", target)
        if mm and mm.group(1) in LANGS:
            tl, target = mm.group(1), mm.group(2)
        if target.startswith(":"):
            target = target[1:]
        if not target or SKIP.match(target):
            continue
        if "#" in target and target.split("#", 1)[1].strip():
            # 문서의 한 절로 가는 링크(악단 문서 안의 실내악단 절 등)는 다른 대상이다
            continue
        out.append(Link(tl, norm_title(target), shown, m.start()))
    for m in re.finditer(r"\{\{\s*sortname\s*\|([^{}]*)\}\}", text, re.I):
        parts = [p.strip() for p in m.group(1).split("|") if "=" not in p]
        if len(parts) >= 2:
            first, last = parts[0], parts[1]
            target = parts[2] if len(parts) >= 3 and parts[2] else f"{first} {last}"
            out.append(Link(lang, norm_title(target), f"{first} {last}", m.start()))
    for m in re.finditer(r"\{\{\s*(?:ill|interlanguage link)\s*\|([^{}]*)\}\}", text, re.I):
        parts = [p.strip() for p in m.group(1).split("|") if "=" not in p]
        if parts:
            out.append(Link(lang, norm_title(parts[0]), parts[0], m.start()))
        for i in range(1, len(parts) - 1, 2):
            if parts[i] in LANGS and parts[i + 1]:
                out.append(Link(parts[i], norm_title(parts[i + 1]), parts[0], m.start()))
    return sorted(out, key=lambda x: x.pos)
