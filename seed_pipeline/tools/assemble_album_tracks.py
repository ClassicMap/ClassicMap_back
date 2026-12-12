"""같은 녹음의 악장 트랙(YouTube 앨범 트랙)을 파일 하나로 이어 새 원본을 만든다.

맥미니(yt-dlp·ffmpeg 있음)에서 손으로 돌리는 오프라인 도구다. 표준 라이브러리만 쓴다.

    python3 assemble_album_tracks.py plan   --spec spec.json --work <외장 디스크 폴더>
    python3 assemble_album_tracks.py fetch  --work <폴더>
    python3 assemble_album_tracks.py check  --work <폴더>
    python3 assemble_album_tracks.py concat --work <폴더> --originals-dir <폴더>

spec.json:
    {"pieceId": 121, "humanReviewed": false,
     "tracks": [{"videoId": "hp1G3qUY5X8", "piecePartId": 38285}, ...]}

- plan: 트랙마다 yt-dlp 메타데이터를 읽어 같은 연주 판정을 한다(설계안 2026-12-12).
  HIGH = 같은 「- Topic」 채널 · 같은 album · 모음 앨범 아님 · 연주자 표기가 같음.
  MEDIUM = 같은 공식 채널(Topic 아님) 묶음이고 spec 의 humanReviewed 가 true.
  그 밖은 LOW 로 멈춘다(잇지 않는다). 이름만으로 묶지 않는다.
- fetch: 운영 클리퍼와 같은 형식(`YTDLP_FORMAT`)으로 트랙을 받는다.
- check: 소리 점검. 표본화율·채널 수·코덱이 같아야 하고, 트랙마다 센 쪽 음량(EBU R128
  「LRA high」, 단기 음량 95 백분위)의 차이가 `MAX_LOUDNESS_SPREAD_LU` 를 넘으면 확신도를 한 단계
  내린다(HIGH→MEDIUM, MEDIUM→LOW). 통합 음량은 악장 성격(여린 안단테·센 알레그로)에 따라 같은
  녹음 안에서도 8 LU 넘게 달라 쓰지 않는다. 센 쪽 음량은 녹음·마스터링 레벨을 따른다.
- concat: 트랙을 앨범 그대로(사이 무음을 더하거나 빼지 않고) 잇는다. 영상은 그대로 복사하고 소리만
  풀어서(concat 필터) 다시 인코딩한다. 소리까지 복사하면 트랙마다 AAC 앞 여분(priming)이 남아
  경계가 밀린다(짐머만 즉흥곡 3번째 트랙에서 36ms, 소리만 concat 분리기로 다시 인코딩해도
  23ms). 결과 파일은 클리퍼 보관 원본 이름(`{id}-{formatHash}.mp4`)으로 두고, 조각 경계는 각
  트랙 파일의 길이로 적는다. `assembled-sources.jsonl` 한 줄(load_assembled_sources 입력)을 낸다.

이어 붙인 원본 id 는 `__a` + sha256(트랙 id 를 쉼표로 이은 것)의 앞 8자다.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import shutil
import subprocess
import sys
from dataclasses import dataclass
from pathlib import Path

# 운영 클리퍼 Deployment 의 YTDLP_FORMAT 과 같은 문자열이다(2026-12-12 읽음). 보관 원본 이름의
# 포맷 해시가 이 문자열의 SHA-256 앞 12자라, 한 글자라도 다르면 클리퍼가 이은 원본을 못 찾는다.
# 클립은 원본을 그대로 복사해 자르므로 영상은 H.264 여야 한다(AV1 은 옛 기기에서 못 푼다).
YTDLP_FORMAT = (
    "bestvideo[ext=mp4][vcodec^=avc1][height<=720]+bestaudio[ext=m4a]"
    "/best[ext=mp4][vcodec^=avc1]/best[ext=mp4]"
)
FORMAT_HASH = hashlib.sha256(YTDLP_FORMAT.encode()).hexdigest()[:12]
VIDEO_CODEC = "h264"
AUDIO_BITRATE = "192k"
# 같은 앨범 안에서도 여린 곡과 센 곡의 센 쪽 음량이 6.8 LU(짐머만 즉흥곡) 벌어졌다. 이 점검은
# 녹음 시기·마스터링이 크게 다른 트랙을 거르는 거친 문지기다. 조율 높이(librosa estimate_tuning)도
# 재 봤지만 같은 앨범 안에서 19~41센트 흔들려 판정에 쓰지 않는다(2026-12-12).
MAX_LOUDNESS_SPREAD_LU = 10.0
COMPILATION_WORDS = (
    "best of",
    "essential",
    "greatest",
    "collection",
    "anthology",
    "years of",
    "the very best",
    "top ",
    "masterpieces",
    "classics for",
    "music for",
    "relaxing",
    "complete edition",
    "edition box",
)
TOPIC_SUFFIX = " - Topic"


@dataclass(frozen=True)
class TrackMeta:
    video_id: str
    piece_part_id: int | None
    channel: str
    channel_id: str
    album: str | None
    artist: str | None
    track: str | None
    title: str
    duration_s: int


def assembled_video_id(video_ids: list[str]) -> str:
    digest = hashlib.sha256(",".join(video_ids).encode()).hexdigest()
    return "__a" + digest[:8]


def assembled_source_url(video_ids: list[str]) -> str:
    return "https://www.youtube.com/watch_videos?video_ids=" + ",".join(video_ids)


def is_compilation(album: str) -> bool:
    lowered = album.lower()
    return any(word in lowered for word in COMPILATION_WORDS)


def judge(tracks: list[TrackMeta], human_reviewed: bool) -> tuple[str, list[str]]:
    """같은 연주 판정. (HIGH|MEDIUM|LOW, 이유 목록)"""
    reasons: list[str] = []
    channels = {track.channel_id for track in tracks}
    if len(channels) != 1:
        return "LOW", ["채널이 여럿임"]
    channel = tracks[0].channel
    if channel.endswith(TOPIC_SUFFIX):
        albums = {track.album for track in tracks}
        if None in albums or len(albums) != 1:
            return "LOW", ["앨범 정보가 없거나 트랙마다 다름"]
        album = tracks[0].album or ""
        if is_compilation(album):
            return "LOW", [f"모음 앨범으로 보임: {album}"]
        artists = {track.artist for track in tracks}
        if None in artists or len(artists) != 1:
            return "LOW", ["연주자 표기가 트랙마다 다름"]
        reasons.append(f"같은 Topic 채널·같은 앨범: {channel} / {album}")
        return "HIGH", reasons
    if human_reviewed:
        return "MEDIUM", [f"같은 공식 채널 묶음, 사람이 확인함: {channel}"]
    return "LOW", [f"Topic 채널이 아니고 사람 확인 없음: {channel}"]


def lower_confidence(confidence: str) -> str:
    return {"HIGH": "MEDIUM", "MEDIUM": "LOW"}.get(confidence, "LOW")


def boundaries(durations_ms: list[int]) -> list[tuple[int, int]]:
    """트랙 길이로 이은 파일 안 범위를 낸다. 앨범 그대로 이으므로 틈이 없다"""
    spans: list[tuple[int, int]] = []
    start = 0
    for duration in durations_ms:
        spans.append((start, start + duration))
        start += duration
    return spans


def run(command: list[str]) -> str:
    completed = subprocess.run(command, check=True, capture_output=True, text=True)
    return completed.stdout + completed.stderr


def tool(name: str) -> str:
    found = shutil.which(name) or str(Path("/opt/homebrew/bin") / name)
    if not Path(found).exists():
        raise SystemExit(f"{name} 이 없음")
    return found


def read_json(path: Path) -> dict[str, object]:
    data = json.loads(path.read_text())
    if not isinstance(data, dict):
        raise SystemExit(f"{path} 는 객체여야 함")
    return data


def write_json(path: Path, data: object) -> None:
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")


def as_str(value: object) -> str | None:
    return value if isinstance(value, str) and value else None


def cmd_plan(spec_path: Path, work: Path) -> int:
    spec = read_json(spec_path)
    raw_tracks = spec.get("tracks")
    if not isinstance(raw_tracks, list) or len(raw_tracks) < 2:
        raise SystemExit("tracks 는 2개 이상이어야 함")
    work.mkdir(parents=True, exist_ok=True)
    metas: list[TrackMeta] = []
    for raw in raw_tracks:
        if not isinstance(raw, dict) or not isinstance(raw.get("videoId"), str):
            raise SystemExit("tracks[].videoId 가 필요함")
        video_id = str(raw["videoId"])
        part = raw.get("piecePartId")
        info = json.loads(
            run(
                [
                    tool("yt-dlp"),
                    "--skip-download",
                    "--dump-json",
                    "--no-warnings",
                    f"https://www.youtube.com/watch?v={video_id}",
                ]
            ).splitlines()[0]
        )
        metas.append(
            TrackMeta(
                video_id=video_id,
                piece_part_id=part if isinstance(part, int) else None,
                channel=str(info.get("channel") or ""),
                channel_id=str(info.get("channel_id") or ""),
                album=as_str(info.get("album")),
                artist=as_str(info.get("artist")),
                track=as_str(info.get("track")),
                title=str(info.get("title") or ""),
                duration_s=int(info.get("duration") or 0),
            )
        )
    confidence, reasons = judge(metas, spec.get("humanReviewed") is True)
    plan = {
        "pieceId": spec.get("pieceId"),
        "humanReviewed": spec.get("humanReviewed") is True,
        "assembledVideoId": assembled_video_id([meta.video_id for meta in metas]),
        "confidence": confidence,
        "reasons": reasons,
        "tracks": [meta.__dict__ for meta in metas],
    }
    write_json(work / "plan.json", plan)
    print(json.dumps({"confidence": confidence, "reasons": reasons}, ensure_ascii=False))
    return 0 if confidence != "LOW" else 4


def load_plan(work: Path) -> dict[str, object]:
    plan = read_json(work / "plan.json")
    if plan.get("confidence") == "LOW":
        raise SystemExit("확신도 LOW 라 잇지 않음")
    return plan


def plan_tracks(plan: dict[str, object]) -> list[dict[str, object]]:
    tracks = plan.get("tracks")
    if not isinstance(tracks, list):
        raise SystemExit("plan.tracks 가 없음")
    return [track for track in tracks if isinstance(track, dict)]


def track_path(work: Path, video_id: str) -> Path:
    return work / "tracks" / f"{video_id}.mp4"


def cmd_fetch(work: Path) -> int:
    plan = load_plan(work)
    (work / "tracks").mkdir(exist_ok=True)
    for track in plan_tracks(plan):
        video_id = str(track["video_id"])
        target = track_path(work, video_id)
        if target.exists():
            continue
        run(
            [
                tool("yt-dlp"),
                "--no-warnings",
                "--no-playlist",
                "-f",
                YTDLP_FORMAT,
                "--merge-output-format",
                "mp4",
                "-o",
                str(target),
                f"https://www.youtube.com/watch?v={video_id}",
            ]
        )
        print(f"받음 {video_id}")
    return 0


LOUDNESS_PATTERN = re.compile(r"I:\s+(-?\d+(?:\.\d+)?) LUFS")
LRA_HIGH_PATTERN = re.compile(r"LRA high:\s+(-?\d+(?:\.\d+)?) LUFS")


def probe(path: Path) -> dict[str, object]:
    data = json.loads(
        run(
            [
                tool("ffprobe"),
                "-v",
                "error",
                "-print_format",
                "json",
                "-show_streams",
                "-show_format",
                str(path),
            ]
        )
    )
    streams = data.get("streams", [])
    audio: dict[str, object] = next((s for s in streams if s.get("codec_type") == "audio"), {})
    video: dict[str, object] = next((s for s in streams if s.get("codec_type") == "video"), {})
    output = run(
        [
            tool("ffmpeg"),
            "-nostats",
            "-i",
            str(path),
            "-map",
            "0:a:0",
            "-af",
            "ebur128",
            "-f",
            "null",
            "-",
        ]
    )
    matches = LOUDNESS_PATTERN.findall(output)
    highs = LRA_HIGH_PATTERN.findall(output)
    return {
        "durationMs": round(float(data["format"]["duration"]) * 1000),
        "audioCodec": audio.get("codec_name"),
        "sampleRate": audio.get("sample_rate"),
        "channels": audio.get("channels"),
        "videoCodec": video.get("codec_name"),
        "width": video.get("width"),
        "height": video.get("height"),
        "integratedLufs": float(matches[-1]) if matches else None,
        "lraHighLufs": float(highs[-1]) if highs else None,
    }


def cmd_check(work: Path) -> int:
    plan = load_plan(work)
    probes: dict[str, dict[str, object]] = {}
    for track in plan_tracks(plan):
        video_id = str(track["video_id"])
        probes[video_id] = probe(track_path(work, video_id))
    keys = ("audioCodec", "sampleRate", "channels", "videoCodec", "width", "height")
    mismatched = [key for key in keys if len({str(p[key]) for p in probes.values()}) != 1]
    loudness = [p["lraHighLufs"] for p in probes.values()]
    numbers = [value for value in loudness if isinstance(value, float)]
    spread = max(numbers) - min(numbers) if len(numbers) == len(loudness) else None
    confidence = str(plan["confidence"])
    notes: list[str] = []
    codecs = {str(p["videoCodec"]) for p in probes.values()}
    if codecs != {VIDEO_CODEC}:
        raise SystemExit(f"영상 코덱이 {VIDEO_CODEC} 가 아님: {sorted(codecs)}")
    if mismatched:
        confidence = lower_confidence(confidence)
        notes.append("트랙 형식이 다름: " + ", ".join(mismatched))
    if spread is None or spread > MAX_LOUDNESS_SPREAD_LU:
        confidence = lower_confidence(confidence)
        notes.append(f"센 쪽 음량 차이가 큼: {spread}")
    check = {
        "confidence": confidence,
        "notes": notes,
        "loudnessSpreadLu": spread,
        "tracks": probes,
    }
    write_json(work / "check.json", check)
    print(
        json.dumps({"confidence": confidence, "notes": notes, "spread": spread}, ensure_ascii=False)
    )
    return 0 if confidence != "LOW" else 4


def cmd_concat(work: Path, originals_dir: Path) -> int:
    plan = load_plan(work)
    check = read_json(work / "check.json")
    confidence = str(check["confidence"])
    if confidence == "LOW":
        raise SystemExit("소리 점검에서 LOW 라 잇지 않음")
    tracks = plan_tracks(plan)
    probes = check["tracks"]
    if not isinstance(probes, dict):
        raise SystemExit("check.tracks 가 없음")
    video_ids = [str(track["video_id"]) for track in tracks]
    asm_id = assembled_video_id(video_ids)
    listing = work / "concat.txt"
    listing.write_text(
        "".join(f"file '{track_path(work, video_id).resolve()}'\n" for video_id in video_ids)
    )
    originals_dir.mkdir(parents=True, exist_ok=True)
    target = originals_dir / f"{asm_id}-{FORMAT_HASH}.mp4"
    temporary = originals_dir / f".{asm_id}.part.mp4"
    inputs: list[str] = []
    for video_id in video_ids:
        inputs += ["-i", str(track_path(work, video_id))]
    labels = "".join(f"[{index + 1}:a:0]" for index in range(len(video_ids)))
    run(
        [
            tool("ffmpeg"),
            "-y",
            "-v",
            "error",
            "-f",
            "concat",
            "-safe",
            "0",
            "-i",
            str(listing),
            *inputs,
            "-filter_complex",
            f"{labels}concat=n={len(video_ids)}:v=0:a=1[a]",
            "-map",
            "0:v:0",
            "-map",
            "[a]",
            "-c:v",
            "copy",
            "-c:a",
            "aac",
            "-b:a",
            AUDIO_BITRATE,
            "-movflags",
            "+faststart",
            str(temporary),
        ]
    )
    temporary.replace(target)
    durations = [int(probes[video_id]["durationMs"]) for video_id in video_ids]
    spans = boundaries(durations)
    total = probe(target)
    items = []
    for index, (track, (start, end)) in enumerate(zip(tracks, spans, strict=True), start=1):
        video_id = str(track["video_id"])
        items.append(
            {
                "order": index,
                "provider": "youtube",
                "videoId": video_id,
                "piecePartId": track.get("piece_part_id"),
                "trackStartMs": 0,
                "trackEndMs": end - start,
                "assembledStartMs": start,
                "assembledEndMs": end,
                "evidence": {
                    "channel": track.get("channel"),
                    "channelId": track.get("channel_id"),
                    "album": track.get("album"),
                    "artist": track.get("artist"),
                    "track": track.get("track"),
                    "title": track.get("title"),
                    "reasons": plan.get("reasons"),
                    "soundCheck": probes[video_id],
                    "humanReviewed": plan.get("humanReviewed") is True,
                },
            }
        )
    line = {
        "assembledVideoId": asm_id,
        "pieceId": plan.get("pieceId"),
        "sourceUrl": assembled_source_url(video_ids),
        # 후보 적재기는 원본 길이를 정수 초로 대조한다(durationSeconds * 1000). 트랙 합을 초로
        # 반올림하고, 적재기는 마지막 조각 끝이 이 값과 2초 안이면 받는다.
        "durationMs": round(spans[-1][1] / 1000) * 1000,
        "confidence": confidence,
        "items": items,
    }
    (work / "assembled-sources.jsonl").write_text(json.dumps(line, ensure_ascii=False) + "\n")
    digest = hashlib.sha256(target.read_bytes()).hexdigest()
    write_json(
        work / "concat.json",
        {"file": str(target), "sha256": digest, "probe": total, "sumOfTracksMs": spans[-1][1]},
    )
    print(
        json.dumps(
            {
                "assembledVideoId": asm_id,
                "file": str(target),
                "durationMs": total["durationMs"],
                "sumOfTracksMs": spans[-1][1],
            }
        )
    )
    return 0


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("command", choices=["plan", "fetch", "check", "concat"])
    parser.add_argument("--spec", type=Path)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--originals-dir", type=Path)
    args = parser.parse_args(argv)
    if args.command == "plan":
        if args.spec is None:
            raise SystemExit("--spec 이 필요함")
        return cmd_plan(args.spec, args.work)
    if args.command == "fetch":
        return cmd_fetch(args.work)
    if args.command == "check":
        return cmd_check(args.work)
    if args.originals_dir is None:
        raise SystemExit("--originals-dir 이 필요함")
    return cmd_concat(args.work, args.originals_dir)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
