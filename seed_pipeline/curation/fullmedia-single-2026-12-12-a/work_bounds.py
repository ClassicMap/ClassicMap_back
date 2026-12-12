"""단악장 원본 소리에서 작품 범위(WORK) 후보를 잰다.

음악 프레임은 상대 세기 -38dB 위·스펙트럼 평탄도 0.25 아래인 0.1초 프레임이다(박수·잡음은 평탄도가
높다). 음악 프레임이 3초 창의 90% 넘게 차는 첫 자리가 시작, 마지막 자리 + 1.5초 여운이 끝이다.

    uv run --with numpy --with librosa --with av python -I work_bounds.py audio/*.m4a > bounds.jsonl
"""

import json
import sys

import av
import librosa
import numpy as np

SR = 22050
HOP = 2205
FLATNESS_MAX = 0.25
LEVEL_MIN_DB = -38.0
RUN_FRAMES = 30
TAIL_MS = 1500


def load_mono(path: str) -> np.ndarray:
    container = av.open(path)
    stream = container.streams.audio[0]
    resampler = av.AudioResampler(format="fltp", layout="mono", rate=SR)
    chunks: list[np.ndarray] = []
    for frame in container.decode(stream):
        chunks.extend(part.to_ndarray()[0] for part in resampler.resample(frame))
    chunks.extend(part.to_ndarray()[0] for part in resampler.resample(None))
    return np.concatenate(chunks)


def bounds(path: str) -> dict[str, int | None]:
    samples = load_mono(path)
    rms = librosa.feature.rms(y=samples, frame_length=4096, hop_length=HOP)[0]
    level = 20 * np.log10(np.maximum(rms, 1e-9))
    level -= level.max()
    flatness = librosa.feature.spectral_flatness(y=samples, n_fft=4096, hop_length=HOP)[0]
    music = (level > LEVEL_MIN_DB) & (flatness < FLATNESS_MAX)
    duration_ms = int(len(samples) / SR * 1000)
    start = next(
        (i for i in range(len(music) - RUN_FRAMES) if music[i : i + RUN_FRAMES].mean() > 0.9),
        None,
    )
    end = next(
        (
            i
            for i in range(len(music) - 1, RUN_FRAMES, -1)
            if music[i - RUN_FRAMES : i].mean() > 0.9
        ),
        None,
    )
    return {
        "durMs": duration_ms,
        "startMs": None if start is None else start * 100,
        "endMs": None if end is None else min(duration_ms, end * 100 + TAIL_MS),
    }


def main() -> None:
    for path in sys.argv[1:]:
        print(json.dumps({"file": path.rsplit("/", 1)[-1], **bounds(path)}), flush=True)


if __name__ == "__main__":
    main()
