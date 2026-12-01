# Affine dependencies, bounds and precision

## Contract

| Input | Output |
| --- | --- |
| Grade outputs, rational coefficients, cross-point dependency graph and bounds | Exact derived targets or explicit error witness |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Evaluate exact DAG, check precision and bounds"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Form a DAG of derived-point dependencies and topologically evaluate each affine equality by summing rational products and intercept. Evaluate lower and upper bounds after final target selection. Reject multiple competing definitions, a cycle, contradictory bounds, violated constraint or any non-integer final measurement.

Return PRECISION_REQUIRED for a half-unit final target without rounding. A numeric failure is isolated to the exact size and measurement point, and blocks release.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SM03 | Evaluate affine dependencies and bounds, detecting cycles, contradictory constraints and nonrepresentable final precision. | SM-A01, SM-A03 |
