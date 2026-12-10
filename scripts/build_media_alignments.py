#!/usr/bin/env python3
"""원본 파일(전곡) 악장 단위 정렬 지도를 만든다. load_media_alignments 가 media_alignments 에 넣는다.

    python3 scripts/build_media_alignments.py --manifest manifest.json --audio-dir <폴더> \
        --out media-alignments.jsonl --report report.json

악장마다 원본 구간(source_segments)으로 소리를 잘라 기준 연주 하나에 맞춘다.

- 기준: 반복이 가장 많은 연주. 다른 연주를 거칠게 맞춰 「다른 연주만 가진 대목」(기울기 2.5 초과가
  20초 넘음)이 가장 적은 연주를 고르고, 같으면 길이가 가운데인 연주를 고른다.
- 맞추기(chain): 거친 DTW 경로를 기준 120초마다 잘라 hop 1024 로 다시 DTW 해 잇는다.
  `build_alignment_maps.py` 와 같은 chroma_cens·코사인이고, 원본마다 조율을 한 번 잰다.
- 반복: 기준에만 있는 반복(기울기 0.4 미만이 20초 넘음)은 기준의 자기 닮음으로 반복 길이 L 을 재고,
  기준에서 둘째 판을 뺀 소리로 다시 맞추고, 둘째 판은 이 연주의 같은 대목에 따로 DTW 한다.
  둘째 판은 첫째 판과 같은 곳을 가리켜 지도가 한 번 뒤로 뛴다. 그래서 지도는 줄지 않는 조각(runs) 여러 개다.
- 무효 구간(invalid, 기준 원본 ms): 반복으로 설명 안 되는 기울기 이상, 다른 연주에만 있는 대목,
  음량 이정표·국소 크로마가 2초 넘게 어긋난 곳 앞뒤 5초, manifest 의 overrides(들어 보기 전 구간).
  화면은 그 안에서 지도를 쓰지 않고 악장 안 비율로 맞춘다.

manifest:
  {"pieceId": 75,
   "sources": [{"sourceId": 57, "audio": "NWWbA5H5pEs.m4a", "mediaSha256": "…"}],
   "parts": [{"partId": 40501, "segments": {"57": [9000, 443300], …}}],
   "overrides": [{"partId": 40503, "sourceId": 62, "partOffsetStartMs": 110000,
                  "partOffsetEndMs": 200000, "reason": "listening-needed"}]}
  overrides 의 시각은 기준 연주 악장 시작부터 잰 ms 다.

필요: numpy, librosa, av (맥에서 운명 4악장 × 3연주 약 1분, RSS 1.6GB)
"""
import argparse
import json
import os
import time

import av
import librosa
import numpy as np

SR = 22050
STEP_MS = 500
ANALYZER_VERSION = "chroma-dtw-chain-v1"
SEG_S = 120.0
FINE_HOP = 1024
SLOPE_WINDOW = 40          # 20초(0.5초 격자)
SLOPE_LOW, SLOPE_HIGH = 0.4, 2.5
SLOPE_MIN_LEN = 20         # 10초 넘게 이어져야(창 20초와 합쳐 20초 넘는 이상)
REPEAT_MIN_SIMILARITY = 0.8
CHECK_LIMIT_S = 2.0
CHECK_PAD_MS = 5000


def load_audio(path):
    container = av.open(path)
    resampler = av.AudioResampler(format="flt", layout="mono", rate=SR)
    out = []
    for packet in container.demux(container.streams.audio[0]):
        try:
            frames = packet.decode()
        except av.error.InvalidDataError:
            continue
        for frame in frames:
            for resampled in resampler.resample(frame):
                out.append(resampled.to_ndarray().reshape(-1))
    for resampled in resampler.resample(None):
        out.append(resampled.to_ndarray().reshape(-1))
    container.close()
    return np.concatenate(out).astype(np.float32)


def tuning_of(y):
    piece = 15 * SR
    starts = np.linspace(0, max(len(y) - piece, 0), num=8).astype(int)
    sample = np.concatenate([y[s:s + piece] for s in starts]) if len(y) > piece else y
    return float(librosa.estimate_tuning(y=sample, sr=SR))


def chroma(y, hop, tuning):
    c = librosa.feature.chroma_cens(y=y, sr=SR, hop_length=hop, tuning=tuning)
    c = librosa.util.normalize(c, norm=2, axis=0)
    silent = ~c.any(axis=0)
    c[:, silent] = 1.0 / np.sqrt(c.shape[0])
    return c.astype(np.float32)


def dtw_path(x, y):
    cost, path = librosa.sequence.dtw(X=x, Y=y, metric="cosine")
    path = path[::-1]
    return path, float(cost[-1, -1]) / len(path)


def coarse_hop(*ys):
    return 512 * int(np.ceil(max(len(y) for y in ys) / 512 / 4000))


def grid_for(y):
    return np.arange(0, len(y) / SR * 1000 + 1, STEP_MS, dtype=float)


def to_positions(points_ref, points_other, grid, other_ms):
    pos = np.clip(np.interp(grid, points_ref, np.maximum.accumulate(points_other)), 0, other_ms)
    pos[0] = 0
    return pos


def coarse(yr, yo, tr, to):
    hop = coarse_hop(yr, yo)
    fms = hop / SR * 1000
    path, _ = dtw_path(chroma(yr, hop, tr), chroma(yo, hop, to))
    unique = np.unique(path[:, 0])
    mean = np.array([path[path[:, 0] == i, 1].mean() for i in unique])
    return to_positions((unique + 0.5) * fms, (mean + 0.5) * fms, grid_for(yr), len(yo) / SR * 1000)


def chain(yr, yo, tr, to):
    """기준 yr 과 연주 yo 의 대응점(기준 ms, 연주 ms), 고운 비용"""
    lr, lo = len(yr) / SR * 1000, len(yo) / SR * 1000
    hop = coarse_hop(yr, yo)
    fms = hop / SR * 1000
    path, coarse_cost = dtw_path(chroma(yr, hop, tr), chroma(yo, hop, to))
    cuts = [(0.0, 0.0)]
    for ref_frame, other_frame in path:
        ref_ms = ref_frame * fms
        if ref_ms - cuts[-1][0] >= SEG_S * 1000 and lr - ref_ms > SEG_S * 500:
            cuts.append((ref_ms, other_frame * fms))
    cuts.append((lr, lo))
    ffms = FINE_HOP / SR * 1000
    points_ref, points_other, costs = [], [], []
    for (r0, s0), (r1, s1) in zip(cuts[:-1], cuts[1:]):
        a = yr[int(r0 / 1000 * SR): int(r1 / 1000 * SR)]
        b = yo[int(s0 / 1000 * SR): int(s1 / 1000 * SR)]
        if len(a) < FINE_HOP * 4 or len(b) < FINE_HOP * 4:
            points_ref += [r0, r1]
            points_other += [s0, s1]
            continue
        fine, cost = dtw_path(chroma(a, FINE_HOP, tr), chroma(b, FINE_HOP, to))
        costs.append(cost)
        unique = np.unique(fine[:, 0])
        mean = np.array([fine[fine[:, 0] == i, 1].mean() for i in unique])
        points_ref += list(r0 + (unique + 0.5) * ffms)
        points_other += list(s0 + (mean + 0.5) * ffms)
    return np.array(points_ref), np.array(points_other), float(np.mean(costs)) if costs else coarse_cost


def slope_flags(grid, pos):
    """기울기 이상 구간 [(시작 ms, 끝 ms, 중앙 기울기)]. 기준 격자 ms"""
    if len(pos) <= SLOPE_WINDOW:
        return []
    slope = (pos[SLOPE_WINDOW:] - pos[:-SLOPE_WINDOW]) / (grid[SLOPE_WINDOW:] - grid[:-SLOPE_WINDOW])
    flags, start = [], None
    for i, value in enumerate(slope):
        bad = value < SLOPE_LOW or value > SLOPE_HIGH
        if bad and start is None:
            start = i
        if (not bad or i == len(slope) - 1) and start is not None:
            if i - start >= SLOPE_MIN_LEN:
                flags.append((grid[start], grid[min(i + SLOPE_WINDOW, len(grid) - 1)],
                              float(np.median(slope[start:i + 1]))))
            start = None
    return flags


def repeat_span(yr, tr, start_ms, guess_ms):
    """기준 안에서 start_ms 근처부터 되풀이되는 길이 L(ms)·첫째 판 시작(ms)·자기 닮음"""
    hop = 2048
    c = chroma(yr, hop, tr)
    fs = hop / SR
    a = int(start_ms / 1000 / fs)
    best = (-1.0, 0)
    for length in range(int(guess_ms / 1000 * 0.6 / fs), int(guess_ms / 1000 * 1.4 / fs)):
        n = min(int(60 / fs), c.shape[1] - a - length)
        if n < int(20 / fs):
            continue
        score = float((c[:, a:a + n] * c[:, a + length:a + length + n]).sum(0).mean())
        if score > best[0]:
            best = (score, length)
    similarity, length = best
    while a > 0 and length and float(c[:, a - 1] @ c[:, a - 1 + length]) > 0.8:
        a -= 1
    return length * fs * 1000, a * fs * 1000, similarity


def realign_second_pass(yr, yo, tr, to, grid, pos, first_ms, length_ms):
    """기준 둘째 판을 이 연주의 (한 번뿐인) 같은 대목에 직접 맞춘다. 첫째 판 지도를 L 만큼 민 것보다 템포 차를 따른다"""
    s2, e2 = first_ms + length_ms, first_ms + 2 * length_ms
    o0 = float(np.interp(first_ms, grid, pos))
    o1 = float(np.interp(e2, grid, pos))
    a = yr[int(s2 / 1000 * SR): int(e2 / 1000 * SR)]
    b = yo[int(o0 / 1000 * SR): int(o1 / 1000 * SR)]
    fine, _ = dtw_path(chroma(a, FINE_HOP, tr), chroma(b, FINE_HOP, to))
    ffms = FINE_HOP / SR * 1000
    unique = np.unique(fine[:, 0])
    mean = np.array([fine[fine[:, 0] == i, 1].mean() for i in unique])
    inside = (grid >= s2) & (grid < e2)
    out = pos.copy()
    out[inside] = np.interp(grid[inside] - s2, (unique + 0.5) * ffms,
                            o0 + np.maximum.accumulate((mean + 0.5) * ffms))
    out[inside] = np.maximum.accumulate(out[inside])
    return out


def loud_db(y):
    hop = SR // 10
    return 20 * np.log10(np.sqrt(np.convolve(y * y, np.ones(hop) / hop, "valid")[::hop]) + 1e-6)


def onset_misses(yr, yo, grid, pos):
    """기준의 1초 15dB 넘는 상승을 옮긴 자리 ±4초에서 가장 큰 상승과 견줘 2초 넘게 어긋난 기준 ms"""
    dr, do = loud_db(yr), loud_db(yo)
    rise = dr[10:] - dr[:-10]
    picks = []
    for k in np.argsort(-rise):
        if rise[k] < 15:
            break
        t = (k + 10) / 10
        if t > 3 and all(abs(t - p) > 20 for p in picks):
            picks.append(t)
    misses, checked = [], []
    for t in sorted(picks):
        mapped = float(np.interp(t * 1000, grid, pos)) / 1000
        i0 = max(10, int((mapped - 4) * 10))
        i1 = min(len(do), int((mapped + 4) * 10))
        if i1 <= i0:
            continue
        local = do[i0:i1] - do[i0 - 10:i1 - 10]
        k = int(np.argmax(local))
        if local[k] < 10:
            continue
        diff = (i0 + k) / 10 - mapped
        checked.append((t * 1000, round(diff, 2)))
        if abs(diff) > CHECK_LIMIT_S:
            misses.append(t * 1000)
    return misses, checked


def chroma_misses(yr, yo, grid, pos):
    """기준 30초마다 8초 창을 옮긴 자리 ±6초에서 가장 닮은 곳과 2초 넘게 어긋난 기준 ms"""
    hop = 512
    fms = hop / SR * 1000
    cr = librosa.util.normalize(librosa.feature.chroma_stft(y=yr, sr=SR, hop_length=hop), norm=2, axis=0)
    co = librosa.util.normalize(librosa.feature.chroma_stft(y=yo, sr=SR, hop_length=hop), norm=2, axis=0)
    window, reach = int(8000 / fms), int(6000 / fms)
    misses, checked = [], []
    for k in range(60, len(grid) - 30, 60):
        i0, j0 = int(grid[k] / fms), int(pos[k] / fms)
        block = cr[:, i0:i0 + window]
        if block.shape[1] < window:
            continue
        best, best_lag = -1.0, 0
        for lag in range(-reach, reach + 1, 2):
            j = j0 + lag
            if j < 0 or j + window > co.shape[1]:
                continue
            score = float((block * co[:, j:j + window]).sum() / window)
            if score > best:
                best, best_lag = score, lag
        diff = best_lag * fms / 1000
        checked.append((grid[k], round(diff, 2)))
        if abs(diff) > CHECK_LIMIT_S:
            misses.append(grid[k])
    return misses, checked


def merge(ranges, low, high):
    out = []
    for start, end, reason in sorted((max(low, s), min(high, e), r) for s, e, r in ranges):
        if end <= start:
            continue
        if out and start <= out[-1][1]:
            out[-1][1] = max(out[-1][1], end)
            if reason not in out[-1][2]:
                out[-1][2] += "+" + reason
        else:
            out.append([start, end, reason])
    return out


def runs_of(positions, ref_start_ms):
    runs, start = [], 0
    for i in range(1, len(positions) + 1):
        if i == len(positions) or positions[i] < positions[i - 1]:
            runs.append({"referenceStartMs": ref_start_ms + start * STEP_MS,
                         "positionsMs": [int(v) for v in positions[start:i]]})
            start = i
    return runs


def align_part(part, sources, ys, tunings, overrides):
    segments = {int(k): v for k, v in part["segments"].items()}
    ids = [s for s in sources if s in segments]
    cut = {s: ys[s][int(segments[s][0] / 1000 * SR): int(segments[s][1] / 1000 * SR)] for s in ids}
    lengths = {s: len(cut[s]) for s in ids}
    median = sorted(lengths.values())[len(ids) // 2]
    # 기준 고르기: 다른 연주에만 있는 대목(기울기 2.5 초과)이 가장 적은 연주, 같으면 길이가 가운데
    extras = {}
    for candidate in ids:
        grid = grid_for(cut[candidate])
        extras[candidate] = sum(
            1 for other in ids if other != candidate
            for flag in slope_flags(grid, coarse(cut[candidate], cut[other], tunings[candidate], tunings[other]))
            if flag[2] > SLOPE_HIGH)
    reference = min(ids, key=lambda s: (extras[s], abs(lengths[s] - median), s))
    yr = cut[reference]
    ref_start, ref_end = segments[reference]
    # 기준 격자는 원본 구간 길이로 정한다(적재기가 점 수를 이 길이로 센다)
    grid = np.arange(0, ref_end - ref_start + 1, STEP_MS, dtype=float)
    report = {"partId": part["partId"], "referenceSourceId": reference, "extrasByCandidate": extras, "sources": []}
    lines = []
    for other in ids:
        if other == reference:
            continue
        yo = cut[other]
        other_ms = len(yo) / SR * 1000
        points_ref, points_other, cost = chain(yr, yo, tunings[reference], tunings[other])
        pos = to_positions(points_ref, points_other, grid, other_ms)
        flags = slope_flags(grid, pos)
        info = {"sourceId": other, "flagsBefore": [[round(a / 1000, 1), round(b / 1000, 1), round(s, 2)] for a, b, s in flags]}
        stalls = [f for f in flags if f[2] < SLOPE_LOW]
        if stalls:
            f0, f1, _ = stalls[0]
            start_ms = max(0.0, f0 - SLOPE_WINDOW * STEP_MS / 2)
            length_ms, first_ms, similarity = repeat_span(yr, tunings[reference], start_ms, f1 - f0)
            info["repeat"] = {"firstPassMs": round(first_ms), "lengthMs": round(length_ms), "similarity": round(similarity, 3)}
            if similarity >= REPEAT_MIN_SIMILARITY and length_ms > 0:
                c0 = int((first_ms + length_ms) / 1000 * SR)
                c1 = int((first_ms + 2 * length_ms) / 1000 * SR)
                points_ref, points_other, cost = chain(np.concatenate([yr[:c0], yr[c1:]]), yo,
                                                       tunings[reference], tunings[other])
                folded = np.where(grid < first_ms + length_ms, grid, grid - length_ms)
                pos = np.clip(np.interp(folded, points_ref, np.maximum.accumulate(points_other)), 0, other_ms)
                pos[0] = 0
                pos = realign_second_pass(yr, yo, tunings[reference], tunings[other], grid, pos,
                                          first_ms, length_ms)
                jump = grid >= first_ms + length_ms
                flags = slope_flags(grid[~jump], pos[~jump]) + [
                    (a + first_ms + length_ms, b + first_ms + length_ms, s)
                    for a, b, s in slope_flags(grid[jump] - grid[jump][0], pos[jump])]
                info["repeat"]["applied"] = True
        invalid = []
        for a, b, s in flags:
            reason = "repeat-mismatch" if s > SLOPE_HIGH else "slope"
            invalid.append((ref_start + a, ref_start + b, reason))
        onset_bad, onset_checked = onset_misses(yr, yo, grid, pos)
        chroma_bad, chroma_checked = chroma_misses(yr, yo, grid, pos)
        invalid += [(ref_start + t - CHECK_PAD_MS, ref_start + t + CHECK_PAD_MS, "landmark") for t in onset_bad]
        invalid += [(ref_start + t - CHECK_PAD_MS, ref_start + t + CHECK_PAD_MS, "chroma") for t in chroma_bad]
        for override in overrides:
            if override["partId"] == part["partId"] and override["sourceId"] == other:
                invalid.append((ref_start + override["partOffsetStartMs"], ref_start + override["partOffsetEndMs"], override["reason"]))
        merged = merge(invalid, ref_start, ref_end)
        positions = np.round(segments[other][0] + pos).astype(int)
        info.update({"cost": round(cost, 4), "flagsAfter": [[round(a / 1000, 1), round(b / 1000, 1), round(s, 2)] for a, b, s in flags],
                     "onsetChecked": onset_checked, "chromaChecked": chroma_checked,
                     "invalid": [[round(a / 1000, 1), round(b / 1000, 1), r] for a, b, r in merged]})
        report["sources"].append(info)
        lines.append({
            "pieceId": None, "partId": part["partId"], "sourceId": other, "referenceSourceId": reference,
            "analyzerVersion": ANALYZER_VERSION, "mediaSha256": None, "referenceMediaSha256": None,
            "stepMs": STEP_MS, "referenceStartMs": ref_start,
            "referenceEndMs": int(ref_end),
            "runs": runs_of(positions, ref_start),
            "invalid": [{"referenceStartMs": int(a), "referenceEndMs": int(b), "reason": r} for a, b, r in merged],
            "cost": round(cost, 4),
        })
    return lines, report


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--manifest", required=True)
    parser.add_argument("--audio-dir", required=True)
    parser.add_argument("--out", required=True)
    parser.add_argument("--report", required=True)
    args = parser.parse_args()
    manifest = json.load(open(args.manifest, encoding="utf-8"))
    started = time.time()
    sources = {s["sourceId"]: s for s in manifest["sources"]}
    ys = {sid: load_audio(os.path.join(args.audio_dir, s["audio"])) for sid, s in sources.items()}
    tunings = {sid: tuning_of(y) for sid, y in ys.items()}
    lines, reports = [], []
    for part in manifest["parts"]:
        part_lines, report = align_part(part, list(sources), ys, tunings, manifest.get("overrides", []))
        for line in part_lines:
            line["pieceId"] = manifest["pieceId"]
            line["mediaSha256"] = sources[line["sourceId"]]["mediaSha256"]
            line["referenceMediaSha256"] = sources[line["referenceSourceId"]]["mediaSha256"]
        lines += part_lines
        reports.append(report)
        print(json.dumps({k: v for k, v in report.items()}, ensure_ascii=False)[:2000], flush=True)
    with open(args.out, "w", encoding="utf-8") as handle:
        for line in lines:
            handle.write(json.dumps(line, ensure_ascii=False, separators=(",", ":")) + "\n")
    with open(args.report, "w", encoding="utf-8") as handle:
        json.dump({"pieceId": manifest["pieceId"], "analyzerVersion": ANALYZER_VERSION,
                   "tuning": {str(k): round(v, 3) for k, v in tunings.items()},
                   "seconds": round(time.time() - started, 1), "parts": reports},
                  handle, ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
