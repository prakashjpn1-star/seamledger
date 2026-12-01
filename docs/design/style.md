# Style revisions and measurement identity

## Contract

| Input | Output |
| --- | --- |
| Ordered stable sizes, unit definition and point definitions | Validated style revision and stable sample/point identity |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Validate IDs, order, adjacency and units"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Reject duplicate size IDs or orders, unknown base size, nonadjacent grade steps and unsupported measurement precision. Store grade steps from lower to higher size and ensure required point references exist.

Labels can change without changing identity. Every input measurement must be representable in integer tenths of millimetres.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SM01 | Define stable size and measurement-point IDs, base targets, grade increments, exact units and sample identity. | SM-A01 |
