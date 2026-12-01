# SeamLedger API version 1

| Method | Path under /v1 | Component | Contract |
| --- | --- | --- | --- |
| POST | /styles/imports | [Style revisions and measurement identity](design/style.md) | Preview and commit a validated style revision with stable size/point IDs. |
| POST | /styles/{id}/calculate | [Deterministic bidirectional grading](design/grading.md) | Calculate all targets, grade/formula lineage and bounded diagnostics. |
| POST | /styles/{id}/overrides | [Reviewed overrides and revision impact](design/overrides.md) | Propose or review a size/point override against the current raw target. |
| GET | /styles/{id}/impact | [Reviewed overrides and revision impact](design/overrides.md) | Compare a successor with a named revision and identify approval effects. |
| POST | /samples/{id}/observations | [Sample observations and fit decisions](design/samples.md) | Append one observation revision with expected sample revision. |
| POST | /styles/{id}/fit-decisions | [Sample observations and fit decisions](design/samples.md) | Record reviewer decision with four exact evidence digests. |
| GET | /styles/{id}/release-blockers | [Specification review and publication](design/release.md) | List missing measurements, approvals and unresolved overrides. |
| POST | /styles/{id}/publish | [Specification review and publication](design/release.md) | Recheck blockers and commit frozen specification before export. |

GET /v1/jobs/{id} returns progress and a terminal result. POST /v1/jobs/{id}/cancel requests cancellation before selection. GET /v1/commands/{id} resolves an uncertain mutation using its exact receipt. GET /v1/publications/{id} returns the immutable payload and manifest status. Limit lists with a cursor pinned to a snapshot and include affected stable IDs in detailed diagnostics.

## Command handling

Every mutating request supplies schema_version, command_id, actor_id and expected_revision where applicable. Validate the local session role and target identity. Compare canonical payload digest with stored receipt before any new write. Same ID, actor and payload returns the original response. Changed payload returns COMMAND_CONFLICT. VERSION_CONFLICT returns current_revision without modifying the domain record. Commit the domain changes, audit, sequence and receipt together. On a dropped response, the client reuses the original command ID and body or reads the receipt.

## Results

Return 200 for reads and accepted commands and 202 for bounded jobs. Use 400 for malformed JSON, 403 for role denial, 404 for missing identity, 409 for stale revision, conflicting command or unmet state, 422 for schema/domain diagnostics, 413 for request limits, and 503 for bounded writer contention. Errors return code, message, field path, related stable IDs and current_revision where relevant. A job status is independent of HTTP acceptance of its start command.

[JSON Schemas](../schemas/README.md) cover command and report structure. A schema-valid payload still needs server-side role, record and domain checks.
