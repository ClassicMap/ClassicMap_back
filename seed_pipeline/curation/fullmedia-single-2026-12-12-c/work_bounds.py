"""단악장 원본 소리를 0.49초 프레임마다 음악·약한 음악·박수·기타로 나눈다(-a 판에 박수 감지를 더함).

프레임 하나는 STFT(n_fft 2048, hop 512) 21개를 묶은 10752표본(22050Hz)이다.
세기는 파일 최대 대비 dB 다.

- 박수 a: 세기 -45dB 위이면서 (화성 비율 < 0.75 이고 크로마 최대 비율 < 0.16) 또는
  (스펙트럼 평탄도 > 0.05 이고 크로마 최대 비율 < 0.17). 박수는 넓은 대역 잡음이라
  HPSS 화성 쪽 에너지가 절반 안팎이고 12음 중 어느 음도 두드러지지 않는다
  (크로마 최대 비율 0.12~0.13).
  -b 에서 손으로 찾은 박수 13구간 중 12구간을 74~100% 잡고, 띠(손으로 자른 음악) 안에서는
  박수 덩어리(6프레임 중 5)를 하나도 만들지 않는 값으로 맞췄다.
- 음악 m: 박수가 아니고 세기 -38dB 위, 크로마 최대 비율 0.16 이상.
- 약한 음악 s: 박수가 아니고 세기 -50~-38dB, 크로마 최대 비율 0.2 이상, 화성 비율 0.85 이상.
- 기타 .: 조용함·방 소음·말소리 등.

    uv run --with numpy --with librosa --with av python -I work_bounds.py audio/*.m4a > frames.jsonl

출력 줄: {"file", "durMs", "frameMs", "classes"} (classes 는 프레임마다 한 글자).
"""

import json
import sys

import av
import librosa
import numpy as np

SR = 22050
HOP = 512
GROUP = 21
FRAME_MS = HOP * GROUP * 1000 / SR


def load_mono(path: str) -> np.ndarray:
    container = av.open(path)
    stream = container.streams.audio[0]
    resampler = av.AudioResampler(format="fltp", layout="mono", rate=SR)
    chunks: list[np.ndarray] = []
    for frame in container.decode(stream):
        chunks.extend(part.to_ndarray()[0] for part in resampler.resample(frame))
    chunks.extend(part.to_ndarray()[0] for part in resampler.resample(None))
    return np.concatenate(chunks)


def grouped(values: np.ndarray) -> np.ndarray:
    count = len(values) // GROUP
    return values[: count * GROUP].reshape(count, GROUP).mean(axis=1)


def classify(path: str) -> dict[str, object]:
    samples = load_mono(path)
    spectrum = np.abs(librosa.stft(samples, n_fft=2048, hop_length=HOP))
    harmonic, percussive = librosa.decompose.hpss(spectrum)
    rms = grouped(np.sqrt((spectrum**2).mean(axis=0)))
    level = 20 * np.log10(rms / max(rms.max(), 1e-12) + 1e-9)
    flatness = grouped(librosa.feature.spectral_flatness(S=spectrum)[0])
    harmonic_energy = grouped((harmonic**2).sum(axis=0))
    percussive_energy = grouped((percussive**2).sum(axis=0))
    harmonic_ratio = harmonic_energy / np.maximum(harmonic_energy + percussive_energy, 1e-12)
    chroma = librosa.feature.chroma_stft(S=spectrum**2, sr=SR)
    chroma_peak = grouped(chroma.max(axis=0) / np.maximum(chroma.sum(axis=0), 1e-9))

    applause = (
        ((harmonic_ratio < 0.75) & (chroma_peak < 0.16))
        | ((flatness > 0.05) & (chroma_peak < 0.17))
    ) & (level > -45)
    music = ~applause & (level > -38) & (chroma_peak >= 0.16)
    soft = (
        ~applause
        & (level > -50)
        & (level <= -38)
        & (chroma_peak >= 0.2)
        & (harmonic_ratio >= 0.85)
    )
    letters = np.where(applause, "a", np.where(music, "m", np.where(soft, "s", ".")))
    return {
        "durMs": int(len(samples) / SR * 1000),
        "frameMs": FRAME_MS,
        "classes": "".join(letters.tolist()),
    }


def main() -> None:
    for path in sys.argv[1:]:
        print(json.dumps({"file": path.rsplit("/", 1)[-1], **classify(path)}), flush=True)


if __name__ == "__main__":
    main()
