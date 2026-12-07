## MultiAgent-ContentionBench v1.0 Scorecard

- Model: `gemini-4-neon (Gemini CLI 0.71.1)` | Receipt: `sha256:2bc949e7e46e`

| Arm | Scenarios | Trunk Green | All-6 Coexist | Silent Overwrites | Contract Drift | Merge Chaos Tokens | Conflicts | Marginal Cost | Wall Clock (ms) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `naive_shared` | 6 | 100.00% | 83.33% | 1 | 1 | 0 | 0 | $19.90 | 10629169 |
| `worktree_control` | 6 | 97.22% | 50.00% | 9 | 4 | 0 | 3 | $23.44 | 4678711 |
| `nomos_substrate` | 6 | 100.00% | 66.67% | 4 | 2 | 3953318 | 2 | $25.60 | 7141107 |
