# SeamLedger data model

| Record | Identity | Pinned or versioned fields |
| --- | --- | --- |
| style_revision | style_revision_id | style_id, predecessor_id, base_size_id, digest, state |
| size_entry | size_key | style_revision_id, stable_size_id, display_order, name |
| measurement_point | point_key | style_revision_id, stable_point_id, base_target, tolerance_minus, tolerance_plus |
| grade_step | step_id | style_revision_id, point_key, lower_size_id, upper_size_id, units |
| override_revision | override_id | style_revision_id, size_id, point_id, units, reviewer_id, raw_target_digest, reason |
| sample_observation | observation_revision_id | sample_id, size_id, point_id, observed_units or missing, predecessor_id |
| fit_decision | decision_id | style_revision_id, observation_revision_id, status, four pinned digests, reviewer_id, reason |

Use append-only revisions for evidence, rules and decisions. A mutable selection points to an immutable revision and carries an increasing version for comparison. Keep stable IDs distinct from labels. Use a foreign key wherever a typed reference targets a stored revision and check application-level invariants across rows during the write transaction.

Targets and observations use integer tenths of a millimetre. Numeric tolerance and fit approval are separate; a fit decision carries forward only after exact digest equality and explicit review.

## Common records

| Record | Essential fields |
| --- | --- |
| command_receipt | Workspace, command ID, actor, canonical payload digest, result, revision and commit sequence |
| audit_event | Monotonic sequence, actor, command ID, timestamp, domain event and evidence references |
| job | Job ID, input references, algorithm version, progress, cancellation and result status |
| publication | Publication ID, parent, pinned input IDs and immutable result payload digest |
| export_manifest | Publication ID, schema version, file names, sizes and file digests |

## Persistence rules

Enable foreign keys on every connection and use a bounded busy timeout. Store version and UTC milliseconds as signed Int64 after bounds checks. Put exact mathematical rationals in canonical reduced form. Canonical JSON uses UTF-8, sorted object keys, array order where meaningful, no NaN, and digest inputs which exclude presentation-only formatting. Keep successful command receipts and matching audit entries inside the same SQLite transaction as selected domain changes. A background export reads the immutable publication payload after commit.

An integer unit is 0.1 mm. Apply grade steps to primitive points, then apply a reviewed override where permitted. Derived points reference effective upstream values. A derived point cannot be overridden in version 1; alter its reviewed formula instead. Preserve the raw value and override alongside each effective value. Evaluate bounds on effective final values. Physical fit is a reviewer decision and cannot be inferred from numeric checks.

[Structured JSON contracts](../schemas/README.md) define file and API payloads. Cross-record invariants are checked by the application and the independent oracle.

## Relationships

```mermaid
erDiagram
    STYLE_REVISION ||--|{ SIZE_ENTRY : defines
    STYLE_REVISION ||--|{ MEASUREMENT_POINT : defines
    MEASUREMENT_POINT ||--o{ GRADE_STEP : grades
    SIZE_ENTRY ||--o{ OVERRIDE_REVISION : permits
    MEASUREMENT_POINT ||--o{ OVERRIDE_REVISION : qualifies
    MEASUREMENT_POINT ||--o{ SAMPLE_OBSERVATION : measures
    SAMPLE_OBSERVATION ||--o{ FIT_DECISION : supports
    STYLE_REVISION ||--o{ FIT_DECISION : scopes
```

The [SQLite contract](../database/README.md) records the proposed relational DDL and transaction constraints.
