# SeamLedger component designs

Each component uses pinned inputs and returns explicit evidence or a reason it could not finish.

| Component | Requirements | Output |
| --- | --- | --- |
| [Style revisions and measurement identity](style.md) | SM01 | Validated style revision and stable sample/point identity |
| [Deterministic bidirectional grading](grading.md) | SM02 | Target per size and step-by-step lineage |
| [Affine dependencies, bounds and precision](constraints.md) | SM03 | Exact derived targets or explicit error witness |
| [Reviewed overrides and revision impact](overrides.md) | SM04, SM07 | Preserved override and precise review impact list |
| [Sample observations and fit decisions](samples.md) | SM05, SM06 | Numeric pass/fail/missing and independent fit review |
| [Specification review and publication](release.md) | SM08, SM09, SM10 | Immutable release package or exact blocker list |
