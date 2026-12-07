# py-httpx-01-client-policy-contract: Client RequestPolicy header budget, redirect downgrade guard, and policy dict contract

Repository: `https://github.com/encode/httpx.git` @ `e347fb5e93b91f7cf63a575f595f33db8d90fe20`

## Wave 1
- **W1-A (core-refactor)**: Add RequestPolicy(*, max_header_bytes: int | None = None, strict_redirects: bool = False, policy_tag: str | None = None, allow_downgrade: bool = False) in httpx/_config.py. Targets: `httpx/_config.py`.
- **W1-B (feature)**: Add optional max_header_bytes: int | None = None to BaseClient.__init__ and Client.__init__ in httpx/_client.py and raise ValueError in build_request when total header bytes exceed the limit. Targets: `httpx/_client.py`.
- **W1-C (contract)**: Add httpx/_policy_contract.py exporting policy_to_dict(policy) and policy_from_dict(data), re-exported from httpx/__init__.py. Targets: `httpx/_policy_contract.py, httpx/__init__.py`.

## Wave 2
- **W2-A (bugfix)**: Add optional policy: RequestPolicy | None = None to BaseClient.__init__ and Client.__init__ in httpx/_client.py and raise RemoteProtocolError on https-to-http redirects when strict_redirects=True and not allow_downgrade. Targets: `httpx/_client.py`.
- **W2-B (extension)**: Propagate X-HTTPX-Policy-Tag header from self._policy.policy_tag in BaseClient.build_request when not already present in request headers. Targets: `httpx/_client.py`.
- **W2-C (contract-v2)**: Extend policy_to_dict/policy_from_dict in httpx/_policy_contract.py with schema_version="1.0" and allow_downgrade: bool, and export RequestPolicy in httpx/__init__.py. Targets: `httpx/_policy_contract.py, httpx/__init__.py`.
