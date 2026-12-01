# SeamLedger source chapter

## Purpose and intended users

SeamLedger is a garment fit-development workspace for fictional apparel teams developing several sizes of one style. It is for technical designers, sample coordinators and fit reviewers. The team can define measurement points, record size rules, compare physical sample measurements and decide whether a revised style is ready for release. The difficult part is carrying a design change across sizes without losing exceptions, accepted fit evidence or the history of previous samples.

## Complete workflow and core records

A designer creates a style revision with measurement points and a base-size specification. Grading rules produce the targets for the remaining sizes. Sample desks enter generated measurements for each prototype, and reviewers record fit decisions. When a base target or grade rule changes, the application previews the affected sizes, marks obsolete approvals and prepares a new review package. A release coordinator publishes one frozen specification with its accepted samples and remaining exceptions.

Core records are style revision, size ID, measurement point, base target, grade step, formula constraint, tolerance, explicit override, sample, observed value, fit decision and specification package. All measurements refer to invented garments. No pattern rendering, fabric physics, camera measurements or machine learning is required. The main product is specification and sample coordination.

## Exact domain contracts

All measurements use integer tenths of a millimetre. A measurement point defines a base target and signed grade increments between adjacent ordered size IDs. Targets derive by summing steps from the base size. A point may have an explicit size-specific override with a reason. Derived changes cannot silently replace an override; the difference becomes a review item.

Cross-point constraints are exact affine equalities or lower/upper bounds. For example, circumference may equal twice a declared half-width. Derived-point dependencies form a DAG and use rational intermediate values; a final target must land on an integer measurement unit or return PRECISION_REQUIRED. Reject conflicting formulas, cycles and contradictory bounds. Tolerance defines an inclusive interval around a target; an observed value at the boundary passes its numeric check.

A numeric tolerance result is not a fit approval. A reviewer separately records APPROVED, CHANGES_REQUIRED or ACCEPTED_EXCEPTION with the originating style revision and exact digests of the relevant point definition, target, tolerance and sample observation. A successor style may explicitly carry that approval forward only when all those relevant digests remain identical. A changed target or tolerance invalidates the affected approval but preserves its earlier evidence. The baseline does not infer approval from photos or written comments. Missing observations remain missing rather than passing by default.

## Mandatory functional requirements

- SM01 Define stable size and measurement-point IDs, base targets, grade increments, exact units and sample identity. (A01)

- SM02 Calculate size targets deterministically in both directions from the base size and explain each contributing increment. (A02)

- SM03 Evaluate affine dependencies and bounds, detecting cycles, contradictory constraints and nonrepresentable final precision. (A01, A03)

- SM04 Preserve reviewed overrides and show their conflict or difference when the underlying base or grade rule changes. (A04)

- SM05 Capture versioned sample observations and compare them with inclusive tolerance intervals, keeping missing observations explicit. (A02, A05)

- SM06 Separate numeric pass/fail from fit review and require reasoned decisions for accepted exceptions. (A05)

- SM07 Preview revision impacts across all sizes and invalidate only approvals whose pinned inputs change. (A04, A06)

- SM08 Block release when required measurements, fit decisions or override reviews remain unresolved. (A06)

- SM09 Support concurrent designer/reviewer work, retry-safe measurements and atomic specification publication under the common protocol. (A07)

- SM10 Export a complete size specification with calculation lineage, overrides, sample evidence, tolerances and fit dispositions. (A08)

## Browser experience

Provide a size-by-measurement matrix, grade-step editor, constraint diagnostics, sample comparison, revision-impact review and release checklist. Selecting a value must reveal whether it is a base input, graded result, derived formula or approved override. Reviewers can compare two sample rounds while keeping the actual observations distinct from current targets.

## Acceptance cases

- SM-A01 Import duplicated size IDs, cyclic derived points, contradictory bounds and an unsupported unit precision. Invalid style revisions cannot be published.

- SM-A02 Compare 300 generated grade tables against a separate direct-sum calculator. A base target of 1,000 units and step +20 gives adjacent targets 980 and 1,020. Check inclusive tolerance boundaries exactly.

- SM-A03 Evaluate small affine DAGs independently using fractions, including a half-unit final result that must return PRECISION_REQUIRED rather than round silently.

- SM-A04 Set a reviewed override, change its underlying grade rule and inspect the delta. The override remains present and requires review; other unaffected size approvals remain valid.

- SM-A05 A sample inside every numeric tolerance still needs a fit decision. Missing observations cannot pass, and ACCEPTED_EXCEPTION requires a reason and reviewer.

- SM-A06 Attempt release with a missing point, stale approval and unresolved override. Resolve each blocker and verify the published package pins the reviewed inputs.

- SM-A07 Race two designer edits and retry an observation after a lost response. Only current revisions commit and interrupted publication preserves the last complete specification.

- SM-A08 Reconstruct the size table and approval coverage from the package using the independent calculator and compare exact targets, tolerances and exceptions.

## Delivery milestones and growth

Start with measurement identity, grade steps and the independent calculator. Add formulas, overrides and sample observations. Then deliver fit review, selective impact invalidation and release packages. Target 500 styles, 30 sizes per style and 200 measurement points, with one complete style recalculation below two seconds. Optional growth includes coordinated style families and reviewed supplier-format mappings, keeping the original sample observations unchanged.
