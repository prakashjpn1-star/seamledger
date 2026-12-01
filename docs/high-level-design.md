# SeamLedger high-level design

Track grade rules, measurements and fit review across a size range while preserving the original evidence from earlier samples. The browser presents previews and explanations. The application service makes authoritative decisions using a pinned SQLite revision and the applicable rules.

```mermaid
flowchart TB
    B[Browser workspaces] --> H[Loopback HTTP adapter]
    T[Headless test client] --> A[Application commands]
    H --> A
    A --> X[(SQLite and command receipts)]
    A --> J[Bounded job queue]
    J --> P[Staged package writer]
    P --> S[Verified selected manifest]
    A --> C0["Style revisions and measurement identity"]
    A --> C1["Deterministic bidirectional grading"]
    A --> C2["Affine dependencies, bounds and precision"]
    A --> C3["Reviewed overrides and revision impact"]
    A --> C4["Sample observations and fit decisions"]
    A --> C5["Specification review and publication"]
```

## Component ownership

| Component | Input | Output |
| --- | --- | --- |
| [Style revisions and measurement identity](design/style.md) | Ordered stable sizes, unit definition and point definitions | Validated style revision and stable sample/point identity |
| [Deterministic bidirectional grading](design/grading.md) | Base target and signed adjacent steps | Target per size and step-by-step lineage |
| [Affine dependencies, bounds and precision](design/constraints.md) | Grade outputs, rational coefficients, cross-point dependency graph and bounds | Exact derived targets or explicit error witness |
| [Reviewed overrides and revision impact](design/overrides.md) | Prior approved override plus old/new raw and effective target lineage | Preserved override and precise review impact list |
| [Sample observations and fit decisions](design/samples.md) | Sample ID/revision, observed value, target/tolerance digest and reviewer decision | Numeric pass/fail/missing and independent fit review |
| [Specification review and publication](design/release.md) | Computed targets, overrides, sample evidence and exact approval digests | Immutable release package or exact blocker list |

## User journey and lifecycle

A fictional Tiruppur workshop develops a lightweight overshirt. A Bengaluru reviewer compares sizes S, M and L after the base chest target changes, then checks which fit decisions can be carried forward.

DRAFT → CALCULATED → IN_REVIEW → RELEASED. Recalculation and later observations create successor drafts or observations. Published targets, exceptions and original sample evidence stay pinned.

```mermaid
sequenceDiagram
    actor User
    participant UI as Browser
    participant API as Application service
    participant DB as SQLite writer
    participant Job as Bounded worker
    User->>UI: Review preview against selected revision
    UI->>API: Commit command ID and expected revision
    API->>DB: Begin immediate and check receipt
    alt Same accepted command and payload
        DB-->>UI: Original receipt
    else New command with valid current revision
        API->>DB: Persist domain changes, audit and receipt
        DB-->>UI: Committed sequence and new revision
        DB-->>Job: Pending export reference if required
        Job->>Job: Stage files, verify digests, publish manifest
    else Stale revision or conflicting command ID
        DB-->>UI: Conflict with current revision and affected IDs
    end
```

Run bounded calculation and export jobs on a pinned input revision. Capture that identity before queuing, build outside the SQLite write transaction and check the relevant current_revision before selecting a result. A frozen publication is always readable by its own ID. Show progress, a cancel action before selection, and an explicit terminal status.

## Decisions and risk

An integer unit is 0.1 mm. Apply grade steps to primitive points, then apply a reviewed override where permitted. Derived points reference effective upstream values. A derived point cannot be overridden in version 1; alter its reviewed formula instead. Preserve the raw value and override alongside each effective value. Evaluate bounds on effective final values. Physical fit is a reviewer decision and cannot be inferred from numeric checks.

Rounding a fractional target or recalculating an earlier sample against a new target hides important fit decisions. Keep exact rational intermediate values, immutable observations and revision-bound approvals.

Targets and observations use integer tenths of a millimetre. Numeric tolerance and fit approval are separate; a fit decision carries forward only after exact digest equality and explicit review.

Read the [data model](data-model.md) for durable records and the [component designs](design/README.md) for narrower rules.
