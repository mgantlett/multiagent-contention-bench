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
run_ticket "W1-A" "PYTHONPATH=. python3 -m pytest -q tests/test_mcb_*.py -k test_w1a"
run_ticket "W1-B" "PYTHONPATH=. python3 -m pytest -q tests/test_mcb_*.py -k test_w1b"
run_ticket "W1-C" "PYTHONPATH=. python3 -m pytest -q tests/test_mcb_*.py -k test_w1c"
run_ticket "W2-A" "PYTHONPATH=. python3 -m pytest -q tests/test_mcb_*.py -k test_w2a"
run_ticket "W2-B" "PYTHONPATH=. python3 -m pytest -q tests/test_mcb_*.py -k test_w2b"
run_ticket "W2-C" "PYTHONPATH=. python3 -m pytest -q tests/test_mcb_*.py -k test_w2c"
echo "$PASS" > "$OUT_DIR/reward.txt"
printf '{"scenario":"%s","coexist":%s}
' "py-httpx-01-client-policy-contract" "$([ "$PASS" = "1" ] && echo true || echo false)" > "$OUT_DIR/scorecard.json"
[ "$PASS" = "1" ]
