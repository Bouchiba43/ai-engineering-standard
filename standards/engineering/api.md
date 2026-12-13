# API and public-interface standard

Applies to HTTP/REST, gRPC, GraphQL (if a project's ADR chose it), events/messages, webhooks, SDKs, CLIs and file formats consumed outside the component that owns them. Short form: [api rules](../../.claude/rules/standard/api.md).

## Contract first
- **MUST** keep the contract in the repository in a machine-readable format (OpenAPI 3.1, protobuf, AsyncAPI, JSON Schema) and treat it as the source of truth.
- **MUST** generate server validation and client code from it, or validate the implementation against it in tests; CI fails when generated code is out of date ("drift check": regenerate, then `git diff --exit-code`).
- **MUST NOT** hand-edit generated files; change the contract and regenerate.
- **MUST** publish a human-readable reference (generated) and keep an API changelog (`docs/api/CHANGELOG.md`) with one line per change.

## Resource and naming conventions (HTTP)
- **SHOULD** use nouns for resources (`/v1/orders/{id}`), HTTP methods for verbs, plural collections, kebab-case paths, camelCase JSON (or the project's chosen case, consistently).
- **MUST** use correct status codes: 200/201/204 success; 400 validation; 401 unauthenticated; 403 authenticated but forbidden; 404 not found **or not yours** (avoid leaking existence); 409 conflict; 422 if the project uses it for semantic errors; 429 rate limited; 5xx server faults only.
- **MUST** version public APIs (`/v1` prefix or a version header) and keep a version stable while clients depend on it.

## Error model
- **MUST** use one error shape across the API, e.g. `{ "code": "ORDER_NOT_CANCELLABLE", "message": "…", "details": {…}, "requestId": "…" }`. `code` is stable and documented; `message` is for humans; no stack traces or internals.
- **SHOULD** follow RFC 9457 (Problem Details) when starting from scratch.

## Safety and reliability
- **MUST** authenticate every non-public operation and authorize it on the server (deny by default); the list of public operations is explicit and reviewed.
- **MUST** make retried side effects idempotent: accept an `Idempotency-Key` header (stored with the request hash and response for a retention window) or use a natural unique key.
- **MUST** paginate every collection (cursor-based by default: `limit` with a maximum, opaque `cursor`), and cap request body sizes.
- **MUST** rate-limit abusable operations (sign-in, sign-up, codes, search, anything costing money or sending messages).
- **MUST** sign outbound webhooks (e.g. Standard Webhooks HMAC with timestamp), retry with backoff, and let receivers deduplicate by event id.

## Data formats
- **MUST** represent money as integer minor units plus an ISO-4217 currency (never floats).
- **MUST** use ISO-8601 UTC timestamps; time zones explicit where local time matters.
- **SHOULD** use opaque, non-sequential public identifiers (UUIDv7/ULID or random) to prevent enumeration.

## Change management
| Change | Classification | Requirement |
|---|---|---|
| New endpoint, optional field, new enum value clients are told to tolerate | Additive | Changelog line |
| New required request field, removed/renamed field, type change, status or error-code change, stricter validation | **Breaking (E1)** | Approval, deprecation notice, version or dual-support period, migration of known callers, changelog |
| Behaviour change with same shape (e.g. different rounding) | Potentially breaking | Treat as E1 unless all callers are verified |

- **MUST** pin existing public behaviour with tests before refactoring around it.
- **MUST** list every known caller (frontends, mobile app versions in the field, partners, webhooks) in the PR of a breaking change.
