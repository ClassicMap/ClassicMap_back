"""수상 부문 영어(curation/award-rebuild-2026-12-19/tools/category_en.py)."""

import importlib.util
from pathlib import Path
from types import ModuleType

import pytest

CATEGORY_EN_PY = (
    Path(__file__).resolve().parents[1]
    / "curation"
    / "award-rebuild-2026-12-19"
    / "tools"
    / "category_en.py"
)


def load() -> ModuleType:
    spec = importlib.util.spec_from_file_location("award_category_en", CATEGORY_EN_PY)
    assert spec is not None and spec.loader is not None
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def test_grammy_uses_source_page_title() -> None:
    en = load().category_en(
        "grammy",
        "최우수 기악 솔로 퍼포먼스",
        "Grammy Award for Best Instrumental Soloist Performance (without orchestra)",
    )
    assert en == "Best Instrumental Soloist Performance (without orchestra)"


@pytest.mark.parametrize(
    ("key", "src", "want"),
    [
        ("gramophone", "Record of the Year", "Record of the Year"),
        ("intl_opera", "Readers\u2019 Award", "Readers' Award"),
        ("chopin", "Piano", "Piano"),
        ("echo", "Sängerin des Jahres", "Female Singer of the Year"),
        ("opus", "Instrumentalist*in des Jahres", "Instrumentalist of the year"),
        ("victoires", "Soliste instrumental de l'année", "Instrumental soloist of the year"),
        ("edison", "평생 공로상", "Lifetime achievement award"),
    ],
)
def test_english_source_or_english_document(key: str, src: str, want: str) -> None:
    assert load().category_en(key, src, None) == want


@pytest.mark.parametrize(
    ("key", "src"),
    [
        # 영어 문서에 대응 부문이 없는 독일어·프랑스어·한국어 원문은 번역하지 않는다
        ("echo", "Konzerteinspielung des Jahres"),
        ("opus", "Bestseller*in des Jahres"),
        ("victoires", "Compositeur de l'année"),
        ("daewon", "대상"),
        ("avery_fisher_grant", "커리어 개발"),
        ("kennedy", None),
    ],
)
def test_no_english_without_source(key: str, src: str | None) -> None:
    assert load().category_en(key, src, None) is None
