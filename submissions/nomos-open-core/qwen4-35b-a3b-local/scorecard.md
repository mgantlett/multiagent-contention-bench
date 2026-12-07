## MultiAgent-ContentionBench v1.0 Scorecard

- Model: `unsloth/Qwen4-35B-A3B-GGUF (UD-IQ2_S, RTX 4080, -np 1)` | Receipt: `sha256:cd470701cfd1`

| Arm | Scenarios | Trunk Green | All-6 Coexist | Silent Overwrites | Contract Drift | Merge Chaos Tokens | Conflicts | Marginal Cost | Wall Clock (ms) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `naive_shared` | 6 | 92.86% | 33.33% | 5 | 5 | 0 | 0 | $0.00 | 5061226 |
| `worktree_control` | 6 | 100.00% | 16.67% | 8 | 6 | 0 | 3 | $0.00 | 4419534 |
| `nomos_substrate` | 6 | 100.00% | 16.67% | 3 | 4 | 3086123 | 3 | $0.00 | 5446891 |
