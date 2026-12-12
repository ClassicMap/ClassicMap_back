from __future__ import annotations

import importlib.util
import sys
from pathlib import Path
from types import ModuleType

import pytest


def load_tool() -> ModuleType:
    path = Path(__file__).resolve().parents[1] / "tools" / "assemble_album_tracks.py"
    spec = importlib.util.spec_from_file_location("assemble_album_tracks", path)
    assert spec is not None and spec.loader is not None
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


tool = load_tool()


def track(
    video_id: str,
    *,
    channel: str = "Krystian Zimerman - Topic",
    channel_id: str = "UCz",
    album: str | None = "Schubert: Impromptus D. 899 & D. 935",
    artist: str | None = "Krystian Zimerman",
) -> object:
    return tool.TrackMeta(
        video_id=video_id,
        piece_part_id=None,
        channel=channel,
        channel_id=channel_id,
        album=album,
        artist=artist,
        track=None,
        title=video_id,
        duration_s=300,
    )


def test_assembled_video_id_is_eleven_chars_and_order_sensitive() -> None:
    first = tool.assembled_video_id(["hp1G3qUY5X8", "X0meyGAtLwI"])
    second = tool.assembled_video_id(["X0meyGAtLwI", "hp1G3qUY5X8"])
    assert len(first) == 11
    assert first.startswith("__a")
    assert first != second


def test_source_url_lists_tracks_in_order() -> None:
    assert (
        tool.assembled_source_url(["a", "b"])
        == "https://www.youtube.com/watch_videos?video_ids=a,b"
    )


def test_same_topic_album_is_high() -> None:
    confidence, _ = tool.judge([track("a"), track("b")], human_reviewed=False)
    assert confidence == "HIGH"


@pytest.mark.parametrize(
    ("other", "reason"),
    [
        (track("b", channel_id="UCother"), "채널"),
        (track("b", album="111 Years of Deutsche Grammophon"), "앨범"),
        (track("b", album=None), "앨범"),
        (track("b", artist="Someone Else"), "연주자"),
    ],
)
def test_mismatched_tracks_are_low(other: object, reason: str) -> None:
    confidence, reasons = tool.judge([track("a"), other], human_reviewed=False)
    assert confidence == "LOW"
    assert reason in reasons[0]


def test_compilation_album_is_low() -> None:
    album = "The Very Best of Schubert"
    confidence, _ = tool.judge(
        [track("a", album=album), track("b", album=album)], human_reviewed=False
    )
    assert confidence == "LOW"


def test_official_channel_needs_human_review() -> None:
    tracks = [
        track("a", channel="Warner Classics", album=None),
        track("b", channel="Warner Classics", album=None),
    ]
    assert tool.judge(tracks, human_reviewed=False)[0] == "LOW"
    assert tool.judge(tracks, human_reviewed=True)[0] == "MEDIUM"


def test_lower_confidence_steps_down() -> None:
    assert tool.lower_confidence("HIGH") == "MEDIUM"
    assert tool.lower_confidence("MEDIUM") == "LOW"
    assert tool.lower_confidence("LOW") == "LOW"


def test_boundaries_are_contiguous() -> None:
    assert tool.boundaries([546000, 290000, 379507]) == [
        (0, 546000),
        (546000, 836000),
        (836000, 1215507),
    ]


def test_format_hash_matches_clipper_archive_name() -> None:
    assert tool.FORMAT_HASH == "4efd52176fa3"
