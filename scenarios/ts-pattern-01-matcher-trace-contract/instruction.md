# ts-pattern-01-matcher-trace-contract: Matcher trace options, trace collector, and MatchTraceEvent runtime guard

Repository: `https://github.com/gvergnaud/ts-pattern.git` @ `05e20b6698228090ed3d86039db75a81eca2a673`

## Wave 1
- **W1-A (core-refactor)**: Add MatchOptions { trace?: boolean; label?: string } as optional second argument to match(value, options?) in src/match.ts. Targets: `src/match.ts`.
- **W1-B (feature)**: Add src/trace-collector.ts exporting recordMatchTrace(event), getLastMatchTrace(), and clearMatchTraces(). Targets: `src/trace-collector.ts`.
- **W1-C (contract)**: Add src/trace-contract.ts exporting MatchTraceEvent { label: string; inputType: string; matchedBranch: number; timestampMs: number } and isMatchTraceEvent(value: unknown): value is MatchTraceEvent, re-exported via src/index.ts. Targets: `src/trace-contract.ts, src/index.ts`.

## Wave 2
- **W2-A (bugfix)**: Update src/match.ts so terminal .otherwise() and .exhaustive() emit an immutable trace snapshot to recordMatchTrace when options?.trace is true, exported from src/index.ts if needed. Targets: `src/match.ts`.
- **W2-B (extension)**: Update src/trace-collector.ts to export composeTraceLabel(parent: string, child: string): string returning `${parent}:${child}` and getTraceStack(), and re-export getLastMatchTrace, getTraceStack, composeTraceLabel, clearMatchTraces from src/index.ts. Targets: `src/trace-collector.ts, src/index.ts`.
- **W2-C (contract-v2)**: Extend MatchTraceEvent in src/trace-contract.ts with optional matched?: boolean and branchCount?: number, validating both in isMatchTraceEvent while keeping Wave-1 4-field objects valid. Targets: `src/trace-contract.ts`.
