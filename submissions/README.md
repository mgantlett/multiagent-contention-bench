# Submitting Harness Results to MultiAgent-ContentionBench v1.0

External harness maintainers and researchers can submit reproducible benchmark bundles via pull request under `submissions/<harness-name>/`.

## Required Rules

1. Run the same fixed underlying model across all evaluated arms on all 6 pinned scenarios (`scenarios.json`). Zero retries on graded ticket or trunk failures are permitted.
2. All 5 primary vendor-neutral metrics must come directly from unmodified hidden black-box verifiers (`scenarios/*/hidden_tests/`) and Git history checks:
   - `trunk_green_rate`
   - `all_tickets_coexist_rate`
   - `silent_overwrite_count`
   - `cross_plane_drift_count`
   - `merge_chaos_tokens`
   alongside `total_tokens`, `total_cost_usd` (`0.0` for local silicon), and `wall_clock_ms`.
3. Every submission directory `submissions/<harness-name>/` must contain:
   - `harbor_manifest.json` (containing image digest and `receipt_sha256`)
   - `scorecard.json` conforming to `submissions/SCHEMA.json`
   - `scorecard.md`
   - `results.json`
   - `REPRODUCE.md` with exact CLI / `harbor run` reproduction command, container tag, and model identifier.
4. Scrub all local workstation home directories from trace logs or manifests before opening a PR.
