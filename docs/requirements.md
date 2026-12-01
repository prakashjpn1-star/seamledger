# SeamLedger product requirements

Track grade rules, measurements and fit review across a size range while preserving the original evidence from earlier samples. The intended users are the technical designer, sample coordinator, fit reviewer and release coordinator.

## Workflow

A fictional Tiruppur workshop develops a lightweight overshirt. A Bengaluru reviewer compares sizes S, M and L after the base chest target changes, then checks which fit decisions can be carried forward.

A designer creates a style revision with measurement points and a base-size specification. Grading rules produce the targets for the remaining sizes. Sample desks enter generated measurements for each prototype, and reviewers record fit decisions. When a base target or grade rule changes, the application previews the affected sizes, marks obsolete approvals and prepares a new review package. A release coordinator publishes one frozen specification with its accepted samples and remaining exceptions.

## Domain rules


All measurements use integer tenths of a millimetre. A measurement point defines a base target and signed grade increments between adjacent ordered size IDs. Targets derive by summing steps from the base size. A point may have an explicit size-specific override with a reason. Derived changes cannot silently replace an override; the difference becomes a review item.

Cross-point constraints are exact affine equalities or lower/upper bounds. For example, circumference may equal twice a declared half-width. Derived-point dependencies form a DAG and use rational intermediate values; a final target must land on an integer measurement unit or return PRECISION_REQUIRED. Reject conflicting formulas, cycles and contradictory bounds. Tolerance defines an inclusive interval around a target; an observed value at the boundary passes its numeric check.

A numeric tolerance result is not a fit approval. A reviewer separately records APPROVED, CHANGES_REQUIRED or ACCEPTED_EXCEPTION with the originating style revision and exact digests of the relevant point definition, target, tolerance and sample observation. A successor style may explicitly carry that approval forward only when all those relevant digests remain identical. A changed target or tolerance invalidates the affected approval but preserves its earlier evidence. The baseline does not infer approval from photos or written comments. Missing observations remain missing rather than passing by default.

## Functional requirements

| ID | Required behaviour | Component | Acceptance |
| --- | --- | --- | --- |
| SM01 | Define stable size and measurement-point IDs, base targets, grade increments, exact units and sample identity. | [Style revisions and measurement identity](design/style.md) | SM-A01 |
| SM02 | Calculate size targets deterministically in both directions from the base size and explain each contributing increment. | [Deterministic bidirectional grading](design/grading.md) | SM-A02 |
| SM03 | Evaluate affine dependencies and bounds, detecting cycles, contradictory constraints and nonrepresentable final precision. | [Affine dependencies, bounds and precision](design/constraints.md) | SM-A01, SM-A03 |
| SM04 | Preserve reviewed overrides and show their conflict or difference when the underlying base or grade rule changes. | [Reviewed overrides and revision impact](design/overrides.md) | SM-A04 |
| SM05 | Capture versioned sample observations and compare them with inclusive tolerance intervals, keeping missing observations explicit. | [Sample observations and fit decisions](design/samples.md) | SM-A02, SM-A05 |
| SM06 | Separate numeric pass/fail from fit review and require reasoned decisions for accepted exceptions. | [Sample observations and fit decisions](design/samples.md) | SM-A05 |
| SM07 | Preview revision impacts across all sizes and invalidate only approvals whose pinned inputs change. | [Reviewed overrides and revision impact](design/overrides.md) | SM-A04, SM-A06 |
| SM08 | Block release when required measurements, fit decisions or override reviews remain unresolved. | [Specification review and publication](design/release.md) | SM-A06 |
| SM09 | Support concurrent designer/reviewer work, retry-safe measurements and atomic specification publication under the common protocol. | [Specification review and publication](design/release.md) | SM-A07 |
| SM10 | Export a complete size specification with calculation lineage, overrides, sample evidence, tolerances and fit dispositions. | [Specification review and publication](design/release.md) | SM-A08 |

## Browser workspace

Provide a size-by-measurement matrix, grade-step editor, constraint diagnostics, sample comparison, revision-impact review and release checklist. Selecting a value must reveal whether it is a base input, graded result, derived formula or approved override. Reviewers can compare two sample rounds while keeping the actual observations distinct from current targets.

## Offline environment and resource targets

The baseline runs on one offline Linux desktop using the installed Python standard library, SQLite, CPU and disk. Local browser windows represent multiple roles. Inventory the installed tools before runtime implementation. Ship static HTML, CSS and browser JavaScript locally. Headless checks and browser features use the same application commands.

Start with measurement identity, grade steps and the independent calculator. Add formulas, overrides and sample observations. Then deliver fit review, selective impact invalidation and release packages. Target 500 styles, 30 sizes per style and 200 measurement points, with one complete style recalculation below two seconds. Optional growth includes coordinated style families and reviewed supplier-format mappings, keeping the original sample observations unchanged.

The resource budget is at most 1 GiB process memory and two background workers. Limits produce a clear incomplete or failure result. These are targets. Capture actual machine, interpreter, workload, seed, five measured runs, median, slowest run and peak RSS after implementation.

## Shared correctness requirements

Keep stable identities independent of display names and order. Use UTC integer milliseconds for stored audit instants and decimal strings for integers outside exact JavaScript range. Record command receipts with domain changes and audit, resolve duplicate command IDs by canonical payload and reject stale revisions. Preview input batches before atomic selection. Pin published output to input and rule revisions. Keep missing, invalid and unresolved evidence distinct. Store backups with verified referenced files.

Use invented garment styles and fictional reviewers. Samples contain garment dimensions only. Do not store real fitting participants, body measurements, images or supplier data.
