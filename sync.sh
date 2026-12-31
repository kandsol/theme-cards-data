#!/bin/bash
# 사용법: bash sync.sh <db_list as_file 결과 파일>
# 아티팩트 DB 카드를 cards.json으로 내보내고, 바뀌었으면 커밋·푸시한다.
set -e
cd "$(dirname "$0")"
git pull -q --ff-only || true
python3 -I export.py "$1" cards.json
if git diff --quiet -- cards.json; then echo "변경 없음"; exit 0; fi
# exported 시각만 바뀐 경우는 올리지 않는다
if [ "$(git diff -U0 -- cards.json | grep -E '^[+-][^+-]' | grep -v -E '"exported(At)?"' | wc -l)" = "0" ]; then git checkout -- cards.json; echo "변경 없음(시각만)"; exit 0; fi
git add cards.json
git commit -q -m "테마주 카드 갱신 $(TZ=Asia/Seoul date '+%m/%d %H:%M')

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01Uc2Qw82BcQWCLbQxFt8vE7"
git push -q origin main && echo "푸시 완료"
