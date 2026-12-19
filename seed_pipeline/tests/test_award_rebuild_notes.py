"""수상 다시 세우기 도구(curation/award-rebuild-2026-12-19/tools/build.py)의 notes 정리."""

import importlib.util
from pathlib import Path
from types import ModuleType

import pytest

BUILD_PY = (
    Path(__file__).resolve().parents[1]
    / "curation"
    / "award-rebuild-2026-12-19"
    / "tools"
    / "build.py"
)


def load_build() -> ModuleType:
    spec = importlib.util.spec_from_file_location("award_rebuild_build", BUILD_PY)
    assert spec is not None and spec.loader is not None
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


@pytest.mark.parametrize("note", ["\u2014", "-", "\u2013", " \u2014 ", "", "\u00b7", None])
def test_clean_note_drops_symbol_only_notes(note: str | None) -> None:
    assert load_build().clean_note(note) is None


@pytest.mark.parametrize("note", ["Verdi: Aida", "최연소 우승 (18세)", "2위", "Op. 35"])
def test_clean_note_keeps_notes_with_letters_or_digits(note: str) -> None:
    assert load_build().clean_note(note) == note
