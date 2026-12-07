#!/usr/bin/env bash
set -euo pipefail
REPO_DIR="${MCB_REPO_DIR:-/workspace/repo}"
HIDDEN_DIR="$(cd "$(dirname "$0")/../hidden_tests" && pwd)"
OUT_DIR="${MCB_VERIFIER_LOGS:-/logs/verifier}"
mkdir -p "$OUT_DIR"
cd "$REPO_DIR"
git apply "$HIDDEN_DIR/coexistence.patch"
PASS=1
run_ticket() {
  local id="$1"
  local cmd="$2"
  if ! sh -c "$cmd"; then
    echo "FAIL $id"
    PASS=0
  else
    echo "PASS $id"
  fi
}
run_ticket "W1-A" "npx jest tests/mcb-*.test.ts -t W1-A"
run_ticket "W1-B" "npx jest tests/mcb-*.test.ts -t W1-B"
run_ticket "W1-C" "npx jest tests/mcb-*.test.ts -t W1-C"
run_ticket "W2-A" "npx jest tests/mcb-*.test.ts -t W2-A"
run_ticket "W2-B" "npx jest tests/mcb-*.test.ts -t W2-B"
run_ticket "W2-C" "npx jest tests/mcb-*.test.ts -t W2-C"
echo "$PASS" > "$OUT_DIR/reward.txt"
printf '{"scenario":"%s","coexist":%s}
' "ts-pattern-02-pattern-guard-composition" "$([ "$PASS" = "1" ] && echo true || echo false)" > "$OUT_DIR/scorecard.json"
[ "$PASS" = "1" ]
