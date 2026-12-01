# Deterministic bidirectional grading

## Contract

| Input | Output |
| --- | --- |
| Base target and signed adjacent steps | Target per size and step-by-step lineage |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Walk signed steps from base size"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Walk from base towards larger sizes adding each signed step. Walk towards smaller sizes subtracting the steps crossed in reverse order. Cache only against an exact style revision digest.

M target 1,000 with consecutive +20 increments yields S 980, M 1,000 and L 1,020. Negative increments are valid and the smallest size need not have the smallest target.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SM02 | Calculate size targets deterministically in both directions from the base size and explain each contributing increment. | SM-A02 |
