#!/usr/bin/env python3
"""듣기 노트(notes.jsonl) 문체 검사.

    python3 .claude/skills/comparison-seed/scripts/lint_listening_notes.py \
        seed_pipeline/curation/<RUN>/notes.jsonl \
        [--points <RUN>/points.jsonl --clips <RUN>/clips.tsv --alignment <RUN>/alignment-maps.jsonl]

규칙은 references/08-listening-notes.md 의 "문체" 와 "들을 곳" 에 있다. 문제가 있으면 1 로 끝난다.
"셋 중 가장 ○○" 처럼 글이 잰 값과 맞는지는 이 검사가 보지 못하므로 따로 대조한다.

들을 곳은 구간에 단다. 같은 구간의 연주 노트는 모두 같은 이름을 같은 순서로 달고,
추천 비교의 두 칩도 같은 이름이다. --points 를 주면 그 이름이 구간 지점 정의와 같은지,
--clips·--alignment 를 더 주면 각 연주의 시각이 정렬 지도로 기준 연주의 같은 지점에 오는지 본다.
"""
import argparse
import csv
import json
import re
import sys
from collections import Counter

BANNED = [
    # 곡선을 옮긴 상투어
    '부풀', '차오르', '차올라', '잦아들', '잦아드', '내려앉', '물결', '머물', '무렵', '남짓',
    # 권유
    '보세요', '귀 기울', '번갈아 들',
    # 분석 말투
    'dB', '%', '곡선', '클립', '녹음', '최고점', '정점',
    # 과장·우열·감정 강요
    '완벽', '압도', '교과서', '거장', '전설', '신들린', '악마', '최고의', '눈물', '전율', '영혼', '마법',
]
# 앱이 영어로 옮기는 사전(front lib/i18n/en/compare.ts 'moment::…')에 있는 이름만 쓴다.
# 새 이름은 사전에 먼저 넣고 여기에 더한다
LABELS = {
    '절정', '첫 절정', '두 번째 절정', '세 번째 절정', '마지막 절정',
    '커지기 시작', '다시 커지기 시작', '가장 여린 곳', '거의 최대', '여려지기 시작', '물러서는 곳', '첫 소리',
    # 악보 이정표
    '서주', '놀람 화음',
    # 2026-12-10 사용자 결정으로 더한 공통 지점용 악보 이름. 앱 영어 사전이 운영에 나간 뒤 적재한다
    '주제가 들어오는 곳', '총주가 터지는 곳', '다시 여리게', '맺는 화음',
}
# 기준 연주로 옮긴 시각이 지점 정의에서 이만큼 안이어야 한다(정렬 지도 0.5초 간격 + 반올림)
POINT_TOLERANCE_MS = 1500
# 지점 수 상한. 악보에서 짚을 지점이 실제로 있는 만큼만 달고, 억지로 채우지 않는다
CLIP_LONG_MS = 90_000    # 띠(클립)가 이보다 길면 3개까지, 아니면 2개까지
WORK_MAX_POINTS = 4      # 전곡 모드 악장(scope=work, 원본 좌표 atMs)
POINT_GAP_MS = 10_000    # 지점 사이
POINT_HEAD_MS = 3_000    # 구간 처음 이 안은 고르지 않는다


def max_points(spec):
    if spec.get('scope') == 'work':
        return WORK_MAX_POINTS
    return 3 if spec['referenceDurationMs'] > CLIP_LONG_MS else 2


def spec_issues(sector, spec):
    found = []
    refs = [p['refMs'] for p in spec['points']]
    limit = max_points(spec)
    if not 1 <= len(refs) <= limit:
        found.append(f'{sector}: 지점 {len(refs)}개(이 구간은 1~{limit}개)')
    if refs != sorted(refs):
        found.append(f'{sector}: 지점이 시간 순서가 아님')
    if refs and refs[0] < POINT_HEAD_MS:
        found.append(f'{sector}: 첫 지점이 구간 처음 {POINT_HEAD_MS // 1000}초 안')
    found += [f'{sector}: 지점 사이 {(b - a) / 1000:.1f}초(10초 넘게 띄움)'
              for a, b in zip(refs, refs[1:]) if b - a <= POINT_GAP_MS]
    if len({p['label'] for p in spec['points']}) != len(refs):
        found.append(f'{sector}: 같은 이름 지점이 둘 이상')
    return found
TIME = re.compile(r'\d+:\d\d')
NOTE_MAX = 75
PAIR_NOTE_MAX = 90
GUIDE_MAX = 230
HEADLINE_MAX = 16
PAIR_TITLE_MAX = 30
# 직접 듣고 쓴 줄은 하이라이트 이름을 그대로 둔다
LISTENED = {'kind': 'listening', 'status': 'done'}


def text_issues(where, text, limit):
    found = [f'{where}: 금지어 "{word}"' for word in BANNED if word in text]
    if TIME.search(text):
        found.append(f'{where}: 본문에 시각')
    if len(text) > limit:
        found.append(f'{where}: {len(text)}자 > {limit}')
    return found


def check(rows):
    issues = []
    headlines = Counter()
    by_sector = {}
    for line, row in rows:
        by_sector.setdefault((row['pieceId'], row['sectorKey']), []).append((line, row))
    for sector, items in by_sector.items():
        kinds = Counter(row['kind'] for _, row in items)
        if kinds['sector'] > 1 or kinds['pair'] > 1:
            issues.append(f'{sector}: 구간 안내·추천 비교가 둘 이상')
        local = Counter(row['headline'] for _, row in items if row['kind'] == 'performance')
        issues += [f'{sector}: 같은 제목 "{h}"' for h, n in local.items() if n > 1]
        # 들어 본 줄도 면제하지 않는다. 같은 칩 줄이 같은 음악 지점이어야 비교가 된다
        issues += sector_moment_issues(sector, items)
        for line, row in items:
            where = f'{line}행 {row["kind"]} {sector[0]}:{sector[1]}'
            listened = LISTENED in row.get('evidence', [])
            if row['kind'] == 'sector':
                text = row['description']
                issues += text_issues(where, text, GUIDE_MAX)
                if text.count('**') not in (0, 2):
                    issues.append(f'{where}: 강조는 한 군데까지')
            elif row['kind'] == 'performance':
                headlines[row['headline']] += 1
                if len(row['headline']) > HEADLINE_MAX:
                    issues.append(f'{where}: 제목 {len(row["headline"])}자 > {HEADLINE_MAX}')
                if row['headline'].endswith('기'):
                    issues.append(f'{where}: 제목이 "~기" 로 끝남')
                issues += text_issues(where + ' 제목', row['headline'], 999)
                issues += text_issues(where, row['note'], NOTE_MAX)
                if not listened:
                    issues += label_issues(where, row.get('moments', []))
            elif row['kind'] == 'pair':
                if ' vs ' in row['title'] or len(row['title']) > PAIR_TITLE_MAX:
                    issues.append(f'{where}: 추천 비교 제목에 "vs" 또는 {PAIR_TITLE_MAX}자 초과')
                issues += text_issues(where + ' 제목', row['title'], 999)
                issues += text_issues(where, row['note'], PAIR_NOTE_MAX)
                if not listened:
                    issues += label_issues(where, row.get('moments', []))
    total = sum(headlines.values())
    for headline, n in headlines.items():
        if n > 2:
            issues.append(f'제목 "{headline}" 을 {n}번 씀(두 번까지)')
    return issues, total


def ordered_labels(moments):
    return tuple(m['label'] for m in sorted(moments, key=lambda m: m.get('atMs', m.get('offsetMs', 0))))


def sector_moment_issues(sector, items):
    """구간 안 연주 노트들의 들을 곳 이름 줄이 모두 같은지, 추천 비교 두 칩이 그 안의 같은 이름인지."""
    found = []
    shapes = {}
    for _, row in items:
        if row['kind'] == 'performance' and row.get('moments'):
            shapes.setdefault(ordered_labels(row['moments']), []).append(row['videoId'])
    if len(shapes) > 1:
        detail = ' / '.join(f'{"+".join(k)}({len(v)})' for k, v in shapes.items())
        found.append(f'{sector}: 연주마다 들을 곳 이름이 다름: {detail}')
    allowed = set().union(*shapes) if shapes else set()
    for _, row in items:
        if row['kind'] != 'pair' or not row.get('moments'):
            continue
        labels = {m['label'] for m in row['moments']}
        if len(row['moments']) != 2 or {m['videoId'] for m in row['moments']} != {row['a'], row['b']}:
            found.append(f'{sector}: 추천 비교 칩은 두 연주에 하나씩')
        if len(labels) != 1:
            found.append(f'{sector}: 추천 비교 두 칩 이름이 다름: {sorted(labels)}')
        elif allowed and not labels <= allowed:
            found.append(f'{sector}: 추천 비교 칩 "{labels.pop()}" 이 연주 노트 칩에 없음')
    return found


def load_points(path):
    points = {}
    with open(path, encoding='utf-8') as handle:
        for line in handle:
            if line.strip():
                row = json.loads(line)
                points[(row['pieceId'], row['sectorKey'])] = row
    return points


def point_issues(rows, points, clips, maps):
    """지점 정의와 이름·순서가 같은지, 정렬 지도로 옮긴 시각이 지점에 오는지."""
    found = []
    for line, row in rows:
        if row['kind'] not in ('performance', 'pair') or not row.get('moments'):
            continue
        sector = (row['pieceId'], row['sectorKey'])
        where = f'{line}행 {row["kind"]} {sector[0]}:{sector[1]}'
        spec = points.get(sector)
        if spec is None:
            found.append(f'{where}: points.jsonl 에 구간 지점 정의가 없음')
            continue
        by_label = {p['label']: p for p in spec['points']}
        if row['kind'] == 'performance' and ordered_labels(row['moments']) != tuple(p['label'] for p in spec['points']):
            found.append(f'{where}: 들을 곳이 구간 지점 정의와 다름')
        for moment in row['moments']:
            point = by_label.get(moment['label'])
            if point is None:
                found.append(f'{where}: "{moment["label"]}" 은 구간 지점이 아님')
                continue
            video = moment.get('videoId', row.get('videoId'))
            clip = clips.get((sector[0], sector[1], video))
            if clip is None or 'atMs' not in moment:
                continue
            clip_id, start_ms = clip
            alignment = maps.get(clip_id)
            if alignment is None:
                found.append(f'{where} {video}: 정렬 지도가 없음(들어서 찍고 근거를 남김)')
                continue
            clip_ms = moment['atMs'] - start_ms
            positions = alignment['positionsMs']
            # 반복을 건너뛴 연주는 지도가 평평해 한 시각에 기준 시각 여럿이 대응한다.
            # 그중 하나라도 지점 근처면 같은 자리로 본다.
            nearest = min(abs(position - clip_ms) for position in positions)
            candidates = [i * alignment['stepMs'] for i, position in enumerate(positions)
                          if abs(position - clip_ms) <= nearest + alignment['stepMs']]
            ref_ms = min(candidates, key=lambda ms: abs(ms - point['refMs']))
            if abs(ref_ms - point['refMs']) > POINT_TOLERANCE_MS:
                found.append(f'{where} {video}: "{moment["label"]}" 이 기준 연주 {ref_ms / 1000:.1f}초로 옮겨짐'
                             f'(지점 {point["refMs"] / 1000:.1f}초)')
    found += [issue for sector, spec in points.items() for issue in spec_issues(sector, spec)]
    return found


def label_issues(where, moments):
    found = [f'{where}: 하이라이트 이름 "{m["label"]}" 은 목록에 없음' for m in moments if m['label'] not in LABELS]
    if len(moments) > WORK_MAX_POINTS:
        found.append(f'{where}: 들을 곳이 {WORK_MAX_POINTS}개 넘음(구간별 상한은 --points 로 봄)')
    return found


def main(argv):
    parser = argparse.ArgumentParser()
    parser.add_argument('notes', nargs='+')
    parser.add_argument('--points')
    parser.add_argument('--clips', help='pieceId, sectorKey, videoId, clipAssetId, startMs 탭 구분')
    parser.add_argument('--alignment', help='alignment-maps.jsonl (clipAssetId, stepMs, positionsMs)')
    args = parser.parse_args(argv)
    rows = []
    for path in args.notes:
        with open(path, encoding='utf-8') as handle:
            rows += [(i, json.loads(line)) for i, line in enumerate(handle, 1) if line.strip()]
    issues, notes = check(rows)
    if args.points:
        clips, maps = {}, {}
        if args.clips:
            with open(args.clips, encoding='utf-8') as handle:
                for r in csv.DictReader(handle, delimiter='\t'):
                    clips[(int(r['pieceId']), r['sectorKey'], r['videoId'])] = (int(r['clipAssetId']), int(r['startMs']))
        if args.alignment:
            with open(args.alignment, encoding='utf-8') as handle:
                maps = {row['clipAssetId']: row for row in map(json.loads, filter(str.strip, handle))}
        issues += point_issues(rows, load_points(args.points), clips, maps)
    for issue in issues:
        print(issue)
    print(f'{len(rows)}줄(연주 노트 {notes}), 문제 {len(issues)}개')
    return 1 if issues else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
