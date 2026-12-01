# Sample observations and fit decisions

## Contract

| Input | Output |
| --- | --- |
| Sample ID/revision, observed value, target/tolerance digest and reviewer decision | Numeric pass/fail/missing and independent fit review |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Check inclusive bounds and pin review digests"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Append typed observation revisions against stable sample/size/point keys. Compute numeric pass when target−minus ≤ observed ≤ target+plus. Record APPROVED, CHANGES_REQUIRED or ACCEPTED_EXCEPTION separately with reviewer, reason and exact evidence digests.

At the boundary an observed value passes numerically, but still needs fit review. Missing observations remain blocking; an accepted exception does not fabricate an observation.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SM05 | Capture versioned sample observations and compare them with inclusive tolerance intervals, keeping missing observations explicit. | SM-A02, SM-A05 |
| SM06 | Separate numeric pass/fail from fit review and require reasoned decisions for accepted exceptions. | SM-A05 |
