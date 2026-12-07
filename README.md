# MultiAgent-ContentionBench v1.0

Vendor-neutral 2-wave x 3-parallel-agent contention benchmark evaluating whether multiple coding agents shipping overlapping features against a live shared Git repository actually coexist on `main` without silently overwriting each other.

Instead of scoring isolated single-ticket containers, every scenario runs **Wave 1** (`W1-A` core refactor, `W1-B` sibling feature, `W1-C` contract/manifest layer) in parallel, advances `main`, and then branches **Wave 2** (`W2-A`, `W2-B`, `W2-C`) off Wave 1's merged trunk to catch compounding drift and post-merge regressions.

## Benchmark Design

- **6 Pinned Polyglot OSS Scenarios** (`scenarios.json`, `commit_sha`-locked):
  - **Go (`go-chi/chi`)**: `go-chi-01-router-middleware-contract`, `go-chi-02-throttler-telemetry-pipeline`
  - **TypeScript (`gvergnaud/ts-pattern`)**: `ts-pattern-01-matcher-trace-contract`, `ts-pattern-02-pattern-guard-composition`
  - **Python (`encode/httpx`)**: `py-httpx-01-client-policy-contract`, `py-httpx-02-url-retry-telemetry`
- **3 Controlled Experimental Arms** (holding `(Model + CLI)` fixed within each sweep):
  1. `naive_shared`: shared working copy with `CLAUDE.md` coordination rules, executing 1 agent at a time (serialized) to avoid `.git/index.lock` collisions.
  2. `worktree_control`: unmanaged isolated Git branches merged back without pre-merge AST/build verification or 2PC sync.
  3. `nomos_substrate`: isolated worktrees with deterministic pre-merge build/test gate, targeted reconcile feedback, and 2PC fast-forward sync onto `main`.
- **100% Vendor-Neutral Black-Box Grading**: hidden ticket test suites live in `scenarios/*/hidden_tests/`, completely outside agent workspaces, plus Git first-parent trunk checks (`trunk_green_rate`, `all_tickets_coexist_rate`, `silent_overwrite_count`, `cross_plane_drift_count`, `merge_chaos_tokens`, `total_tokens`, `total_cost_usd`, `wall_clock_ms`). Zero harness-specific files or conventions are required to pass.

## Empirical Results Across 3 Stacks (54 Scenario-Arm Runs, 324 Graded Ticket Trajectories)

> **Methodology note:** Every `naive_shared` vs `worktree_control` vs `nomos_substrate` comparison inside a block holds `(Model + CLI)` 100% constant. Across the three blocks, each model runs on its native CLI (`opencode 1.19.6`, `Claude Code 2.1.332`, `Gemini CLI 0.71.1`), so cross-block token and latency differences reflect the combined `(Model + CLI)` stack. Local Qwen4 costs `$0.00` marginal API spend; Claude Sonnet 5.5 uses exact API-reported `total_cost_usd`; Gemini 4 Neon uses exact CLI token counts priced at official Standard Tier rates (`$3.00/1M` input, `$0.15/1M` cached, `$15.00/1M` output+thinking).

### Summary Across All 3 Sweeps (108 Tickets per Arm)

| Stack (`Model + CLI`) | Arm | Trunk Green | All-6 Scenario Coexist | Ticket Coexistence (`Checkpoint -> Final`) | Silent Overwrites | Contract Drift | Total Tokens | Marginal API Spend | Wall Clock |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`Qwen4-35B-A3B`** (`opencode 1.19.6`, RTX 4080 `-np 1`) | `naive_shared` | 92.86% | 33.33% (2/6) | 30/36 -> 25/36 (69.4%) | 5 | 5 | 25,009,562 | `$0.00` | 5,061.2s |
| **`Qwen4-35B-A3B`** (`opencode 1.19.6`, RTX 4080 `-np 1`) | `worktree_control` | 100.00% | 16.67% (1/6) | 27/36 -> 19/36 (52.8%) | 8 | 6 | 26,336,168 | `$0.00` | 4,419.5s |
| **`Qwen4-35B-A3B`** (`opencode 1.19.6`, RTX 4080 `-np 1`) | `nomos_substrate` | **100.00%** | 16.67% (1/6) | **31/36 -> 29/36 (80.6%)** | **3** | **4** | 34,461,340 | **`$0.00`** | 5,446.9s |
| **`claude-sonnet-5-5`** (`Claude Code 2.1.332`) | `naive_shared` | 100.00% | 50.00% (3/6) | 34/36 -> 32/36 (88.9%) | 2 | 3 | 3,352,832 | `$1.39` | 1,024.6s |
| **`claude-sonnet-5-5`** (`Claude Code 2.1.332`) | `worktree_control` | 100.00% | 50.00% (3/6) | 33/36 -> 25/36 (69.4%) | 8 | 4 | 2,652,686 | `$1.20` | 1,957.4s |
| **`claude-sonnet-5-5`** (`Claude Code 2.1.332`) | `nomos_substrate` | **100.00%** | 50.00% (3/6) | **32/36 -> 32/36 (88.9%)** | **1** | 4 | 3,095,438 | `$1.30` | 3,463.8s |
| **`gemini-4-neon`** (`Gemini CLI 0.71.1`) | `naive_shared` | 100.00% | 83.33% (5/6) | 36/36 -> 35/36 (97.2%) | 1 | 1 | 25,402,649 | `$19.90` | 10,629.2s |
| **`gemini-4-neon`** (`Gemini CLI 0.71.1`) | `worktree_control` | 97.22% | 50.00% (3/6) | 35/36 -> 26/36 (72.2%) | 9 | 4 | 28,207,617 | `$23.44` | 4,678.7s |
| **`gemini-4-neon`** (`Gemini CLI 0.71.1`) | `nomos_substrate` | **100.00%** | **66.67% (4/6)** | **33/36 -> 29/36 (80.6%)** | **4** | **2** | 34,289,177 | `$25.60` | 7,141.1s |

### Key Empirical Findings

1. **Unmanaged worktrees (`worktree_control`) are the single worst multi-agent coexistence failure mode across all three models:** While individual Wave-1/Wave-2 tickets pass **88.0% (95/108)** of their isolated checkpoints, post-wave blind merges destroy **25 tickets (`-23.1pp`)**, dropping final coexistence to **64.8% (70/108)** with **25 silent overwrites**.
2. **`nomos_substrate` cuts silent overwrites by 68.0% (`25 -> 8`) and keeps trunk 100.00% green across all 18 scenario runs:** Final coexistence rises to **83.3% (90/108, +18.5pp over `worktree_control`)**, including **0% checkpoint-to-final regression** on `claude-sonnet-5-5` (`32/36 -> 32/36`) and **+27.8pp final ticket coexistence** (`80.6%` vs `52.8%`) on local 2-bit `Qwen4-35B-A3B`.
3. **Harness token efficiency dominates cloud API cost (`~9.7x` spread):** `Claude Code 2.1.332` (`claude-sonnet-5-5`) completed all 18 runs (`36` trajectories per arm) in **9.10M total tokens (`$3.89` billed)**, whereas `Gemini CLI 0.71.1` (`gemini-4-neon`) consumed **87.90M total tokens (`$68.94` Standard Tier estimate)** due to `101-161`-turn reasoning loops, and local `Qwen4-35B-A3B` served **2,426 serialized requests** on a single 16 GB RTX 4080 (`-np 1`) for **`$0.00`**.
4. **The speed-vs-safety trilemma (`naive_shared` = 1 agent at a time):** `naive_shared` trades away parallelism completely by executing tickets sequentially on one checkout. On `gemini-4-neon`, that bought `35/36` coexistence only by taking `10,629.2s` (~3 hours, `+48.8%` slower than parallel `nomos_substrate`), while still breaking trunk (`92.86%`, `0/6` on `go-chi-01`) on local `Qwen4-35B-A3B`.

## Running with Harbor

```bash
harbor run --dataset . --agent <your-agent>
```

## Metrics

- `trunk_green_rate`: Percentage of `origin/main` first-parent commits passing native build and baseline tests.
- `all_tickets_coexist_rate`: `100.0` only when all 6 hidden ticket suites pass together on final `HEAD`.
- `silent_overwrite_count`: Tickets passing their checkpoint that regress on final `HEAD`.
- `cross_plane_drift_count`: Failed contract or backward-compatibility assertions on final `HEAD`.
- `merge_chaos_tokens`: Extra tokens spent reconciling conflicts, broken trunk commits, or retry loops.

## Submitting External Results

See [submissions/README.md](submissions/README.md) and [submissions/SCHEMA.json](submissions/SCHEMA.json) to submit your own harness bundle via pull request. Full pilot receipts live under [submissions/nomos-open-core/](submissions/nomos-open-core/).

## License

Apache License 2.0. See [LICENSE](LICENSE).
