# API and public-interface rules

Detail: [standards/engineering/api.md](../../../standards/engineering/api.md). Applies to HTTP/gRPC APIs, events, SDKs, CLIs and file formats consumed by others.

1. **MUST** define the contract first (OpenAPI, protobuf, JSON Schema, AsyncAPI…) in the repository, then generate or validate code from it; CI fails on drift.
2. **MUST** keep changes additive within a version; removing or renaming fields, changing types, status codes or error codes is breaking (E1) and needs approval, a deprecation period and a changelog entry.
3. **MUST** use the project's single error model (stable machine-readable `code`, human message, no internals).
4. **MUST** make retried side-effecting operations idempotent (idempotency key or natural key).
5. **MUST** paginate collections (cursor-based by default) and bound every list, payload size and timeout.
6. **MUST** represent money as integer minor units with a currency, and timestamps as UTC ISO-8601 / timestamptz.
7. **MUST** document every endpoint change in the API changelog in the same PR.
