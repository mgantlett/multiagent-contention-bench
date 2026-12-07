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
run_ticket "W1-A" "go test -run TestW1AContextMeta ."
run_ticket "W1-B" "go test -run TestW1BRouteTagMiddleware ./middleware/..."
run_ticket "W1-C" "go test -run TestW1CManifestContract ."
run_ticket "W2-A" "go test -run TestW2ASubrouterMetaPreserved ."
run_ticket "W2-B" "go test -run TestW2BRouteTagMode ./middleware/..."
run_ticket "W2-C" "go test -run TestW2CManifestCompat ."
echo "$PASS" > "$OUT_DIR/reward.txt"
printf '{"scenario":"%s","coexist":%s}
' "go-chi-01-router-middleware-contract" "$([ "$PASS" = "1" ] && echo true || echo false)" > "$OUT_DIR/scorecard.json"
[ "$PASS" = "1" ]
