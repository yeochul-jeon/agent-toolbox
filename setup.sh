#!/usr/bin/env bash
# install-list.txt 의 배포처와 플러그인을 Claude Code 에 설치한다. 여러 번 실행해도 된다.
#   ./setup.sh         기본 목록
#   ./setup.sh --all   선택 목록까지
set -uo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
LIST="$ROOT/install-list.txt"
ALL=0
case "${1:-}" in
  "") ;;
  --all) ALL=1 ;;
  *) echo "사용법: ./setup.sh [--all]" >&2; exit 2 ;;
esac

for c in claude git python3; do
  command -v "$c" >/dev/null || { echo "$c 명령이 없습니다. 먼저 설치하세요." >&2; exit 1; }
done

FAILED=""
OK=0
run() { # <표시 이름> <명령...>
  local label="$1" out; shift
  if out="$("$@" 2>&1 </dev/null)"; then
    echo "  성공  $label"; OK=$((OK + 1))
  else
    echo "  실패  $label"; printf '%s\n' "$out" | sed 's/^/        /'
    FAILED="$FAILED
  - $label"
    return 1
  fi
}

names() { python3 -c 'import json,sys; print("\n".join(x[sys.argv[1]] for x in json.load(sys.stdin) if x.get("scope","user")=="user"))' "$1"; }
KNOWN="$(claude plugin marketplace list --json | names name)" || { echo "배포처 목록을 읽지 못했습니다." >&2; exit 1; }
INSTALLED="$(claude plugin list --json | names id)" || { echo "플러그인 목록을 읽지 못했습니다." >&2; exit 1; }
has() { printf '%s\n' "$1" | grep -qxF -- "$2"; }

add_marketplace() { # <이름> <출처>
  if has "$KNOWN" "$1"; then run "배포처 갱신 $1" claude plugin marketplace update "$1"
  else run "배포처 등록 $1" claude plugin marketplace add "$2"; fi
}

echo "[1/2] 배포처"
add_marketplace agent-toolbox "$ROOT"
while read -r kind a b; do
  [ "$kind" = marketplace ] && add_marketplace "$a" "$b"
done < "$LIST"

echo "[2/2] 플러그인"
while read -r kind id _; do
  case "$kind" in
    sync|keep) ;;
    optional) [ "$ALL" = 1 ] || { echo "  선택  $id (--all 로 설치)"; continue; } ;;
    marketplace|""|\#*) continue ;;
    *) echo "install-list.txt 에 모르는 종류: $kind" >&2; exit 2 ;;
  esac
  if ! has "$INSTALLED" "$id"; then run "설치 $id" claude plugin install "$id" --scope user
  elif [ "$kind" = keep ]; then echo "  유지  $id"
  else run "업데이트 $id" claude plugin update "$id"; fi
done < "$LIST"

echo
if [ -n "$FAILED" ]; then
  echo "성공 $OK 건. 실패한 항목:$FAILED"
  exit 1
fi
echo "성공 $OK 건, 실패 0 건. 실행 중인 세션은 다시 시작해야 적용됩니다."
