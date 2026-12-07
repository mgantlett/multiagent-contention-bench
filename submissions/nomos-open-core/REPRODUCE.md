# Reproducing Nomos Open-Core & Baseline Submissions (`MultiAgent-ContentionBench v1.0`)

All three submissions hold `(Model + CLI Harness)` strictly constant across all three comparison arms (`naive_shared`, `worktree_control`, `nomos_substrate`), executing all 6 scenarios (2 waves x 3 parallel agents per wave = 36 graded tickets per arm) with zero retries on graded failures.

## 1. Local Sovereign Silicon (`qwen4-35b-a3b-local`)

- **Model**: `unsloth/Qwen4-35B-A3B-GGUF` (`UD-IQ2_S`, 16 GB RTX 4080 VRAM + RAM embedding offload, 64k context, `-np 1`)
- **CLI Harness**: `opencode 1.19.6` (`temperature: 0`) inside Docker image `mcb-agents:v1`
- **Queueing**: OpenAI-compatible `llama.cpp` server (`:8082/v1`) fronted by `LocalInferenceQueueProxy` (`max_observed_in_flight = 1`, `2,426` requests queued, `0` failed requests, `$0.00` marginal API spend)

```bash
MCB_RUN_LIVE_PILOT=1 MCB_PROVIDER=qwen4-local \
  MCB_MODEL_LABEL="unsloth/Qwen4-35B-A3B-GGUF (UD-IQ2_S, RTX 4080, -np 1)" \
  go test -v -timeout 240m -run TestRunLiveMultiAgentPilotSweep ./pkg/sovereign/benchmarks/contention/...
```

## 2. Anthropic Direct API (`claude-sonnet-5-5`)

- **Model**: `claude-sonnet-5-5` via direct `ANTHROPIC_API_KEY`
- **CLI Harness**: `Claude Code 2.1.332` (`--max-turns 25`, exact API-reported billed `total_cost_usd` = `$3.89` across all 18 runs)

```bash
MCB_RUN_LIVE_PILOT=1 MCB_PROVIDER=anthropic-sonnet \
  MCB_MODEL_LABEL="claude-sonnet-5-5 (Claude Code 2.1.332)" \
  go test -v -timeout 120m -run TestRunLiveMultiAgentPilotSweep ./pkg/sovereign/benchmarks/contention/...
```

## 3. Google Gemini Direct API (`gemini-4-neon`)

- **Model**: `gemini-4-neon` via direct `GEMINI_API_KEY`
- **CLI Harness**: `Gemini CLI 0.71.1` (`--yolo`, `--skip-trust`, `NODE_OPTIONS=--dns-result-order=ipv4first`)
- **Cost Note**: Gemini CLI outputs exact token counts (`input`, `cached`, `candidates`, `thoughts`) without a billed USD field; `scorecard.json` applies official Standard Tier rates (`$3.00/1M` uncached input, `$0.15/1M` cached input, `$15.00/1M` candidates + thoughts).

```bash
MCB_RUN_LIVE_PILOT=1 MCB_PROVIDER=gemini-neon \
  MCB_MODEL_LABEL="gemini-4-neon (Gemini CLI 0.71.1)" \
  go test -v -timeout 360m -run TestRunLiveMultiAgentPilotSweep ./pkg/sovereign/benchmarks/contention/...
```

## 4. 1-Command Harbor Evaluation

```bash
harbor run --dataset . --agent <your-agent>
```
