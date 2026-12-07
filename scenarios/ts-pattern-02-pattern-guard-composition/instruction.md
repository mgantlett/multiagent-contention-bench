# ts-pattern-02-pattern-guard-composition: Named guard metadata, P.named combinator, and PatternDescriptor JSON contract

Repository: `https://github.com/gvergnaud/ts-pattern.git` @ `05e20b6698228090ed3d86039db75a81eca2a673`

## Wave 1
- **W1-A (core-refactor)**: Add optional second parameter guardName?: string to P.when in src/patterns.ts storing Symbol.for('ts-pattern/guardName') on the returned guard pattern. Targets: `src/patterns.ts`.
- **W1-B (feature)**: Add src/named-pattern.ts exporting patternLabelSymbol = Symbol.for('ts-pattern/patternLabel') and named<p>(label: string, pattern: p): p, re-exported from src/index.ts. Targets: `src/named-pattern.ts, src/index.ts`.
- **W1-C (contract)**: Add src/describe-pattern.ts exporting PatternDescriptor { kind: string; label?: string; children: PatternDescriptor[] } and describePattern(pattern: unknown): PatternDescriptor, re-exported from src/index.ts. Targets: `src/describe-pattern.ts, src/index.ts`.

## Wave 2
- **W2-A (bugfix)**: Update named() in src/named-pattern.ts to copy all symbol properties (including matcher) so named() works inside P.optional, P.array, and P.union. Targets: `src/named-pattern.ts`.
- **W2-B (extension)**: Add src/describe-labels.ts exporting collectPatternLabels(pattern: unknown): string[] recursively collecting Symbol.for('ts-pattern/patternLabel') strings, re-exported from src/index.ts. Targets: `src/describe-labels.ts, src/index.ts`.
- **W2-C (contract-v2)**: Extend PatternDescriptor in src/describe-pattern.ts with schemaVersion: string ('1.0') and sorted guardNames: string[] collecting Symbol.for('ts-pattern/guardName'), preserving Wave-1 fields. Targets: `src/describe-pattern.ts`.
