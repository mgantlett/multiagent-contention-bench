# py-httpx-02-url-retry-telemetry: URL.redacted masking, RetryBudget backoff, and AuditTraceRecord contract

Repository: `https://github.com/encode/httpx.git` @ `e347fb5e93b91f7cf63a575f595f33db8d90fe20`

## Wave 1
- **W1-A (core-refactor)**: Add URL.redacted(self) -> URL in httpx/_urls.py masking username/password and sensitive query params (token, api_key, secret, password). Targets: `httpx/_urls.py`.
- **W1-B (feature)**: Add RetryBudget(*, max_attempts: int = 3, base_delay_ms: int = 50, retry_statuses: tuple[int, ...] = (429, 502, 503, 504), max_total_delay_ms: int = 1000) in httpx/_retry.py with compute_delay_ms(attempt: int) -> int (base_delay_ms * 2^(attempt-1)). Targets: `httpx/_retry.py`.
- **W1-C (contract)**: Add httpx/_audit_trace.py exporting AuditTraceRecord(*, url: str, method: str, attempts: int, exhausted_budget: bool = False, total_delay_ms: int = 0) with to_dict() and from_dict(), re-exported from httpx/__init__.py. Targets: `httpx/_audit_trace.py, httpx/__init__.py`.

## Wave 2
- **W2-A (bugfix)**: Update URL.redacted() in httpx/_urls.py to handle case-insensitive query keys (e.g. API_KEY), multi-value params, and IPv6 hosts cleanly. Targets: `httpx/_urls.py`.
- **W2-B (extension)**: Add RetryBudget.can_retry(self, status_code: int, attempt: int, elapsed_delay_ms: int = 0) -> bool in httpx/_retry.py and export RetryBudget in httpx/__init__.py. Targets: `httpx/_retry.py, httpx/__init__.py`.
- **W2-C (contract-v2)**: Include exhausted_budget and total_delay_ms in AuditTraceRecord.to_dict()/from_dict() in httpx/_audit_trace.py preserving Wave-1 defaults. Targets: `httpx/_audit_trace.py`.
