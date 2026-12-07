## MultiAgent-ContentionBench v1.0 Scorecard

- Model: `claude-sonnet-5-5 (Claude Code 2.1.332)` | Receipt: `sha256:7e88fdb15b10`

| Arm | Scenarios | Trunk Green | All-6 Coexist | Silent Overwrites | Contract Drift | Merge Chaos Tokens | Conflicts | Marginal Cost | Wall Clock (ms) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `naive_shared` | 6 | 100.00% | 50.00% | 2 | 3 | 0 | 0 | $1.39 | 1024612 |
| `worktree_control` | 6 | 100.00% | 50.00% | 8 | 4 | 0 | 2 | $1.20 | 1957449 |
| `nomos_substrate` | 6 | 100.00% | 50.00% | 1 | 4 | 77744 | 1 | $1.30 | 3463775 |
