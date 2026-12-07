# go-chi-02-throttler-telemetry-pipeline: Throttler rejection callback, request budget guard, and JSON error contract

Repository: `https://github.com/go-chi/chi.git` @ `a13852e080eae0ce6855d94aaab2a3e0ce92f23b`

## Wave 1
- **W1-A (core-refactor)**: Add OnReject func(r *http.Request, reason string) on ThrottleOpts in middleware/throttle.go, invoked on "capacity_exceeded", "timed_out", and "context_canceled". Targets: `middleware/throttle.go`.
- **W1-B (feature)**: Add middleware/request_budget.go exporting const RequestBudgetHeader = "X-Request-Budget-Ms", const AppliedBudgetHeader = "X-Budget-Applied-Ms", and WithRequestBudget(defaultBudget time.Duration) func(http.Handler) http.Handler. Targets: `middleware/request_budget.go`.
- **W1-C (contract)**: Add middleware/throttle_error.go exporting ThrottleErrorPayload{Code string, Reason string, RetryAfterMs int64} (json tags code, reason, retry_after_ms) and WriteThrottleError(w http.ResponseWriter, status int, payload ThrottleErrorPayload) error. Targets: `middleware/throttle_error.go`.

## Wave 2
- **W2-A (bugfix)**: Add middleware/throttle_stats.go exporting ThrottleStats (with Active() int64, Rejected() int64, TrackActive(next http.Handler) http.Handler) and WrapThrottleStats(opts ThrottleOpts, stats *ThrottleStats) ThrottleOpts safe under -race. Targets: `middleware/throttle_stats.go`.
- **W2-B (extension)**: Add middleware/budget_reject.go exporting WithBudgetGuard(onReject func(r *http.Request, reason string)) func(http.Handler) http.Handler returning 504 and calling onReject(r, "budget_exhausted") when X-Request-Budget-Ms <= 0 or ctx.Err() != nil. Targets: `middleware/budget_reject.go`.
- **W2-C (contract-v2)**: Extend ThrottleErrorPayload in middleware/throttle_error.go with BudgetRemainingMs int64 (json:"budget_remaining_ms,omitempty") and set Content-Type: application/json in WriteThrottleError. Targets: `middleware/throttle_error.go`.
