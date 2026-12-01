# Requirement traceability

The requirement and check IDs are those in the source chapter. All listed checks are planned.

| Requirement | Expected behaviour | Design | Acceptance checks |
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

The [engineering contracts](engineering-contracts.md) cover offline operation, collaboration, acceptance evidence and recovery across every component.
