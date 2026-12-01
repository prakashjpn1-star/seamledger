# Specification review and publication

## Contract

| Input | Output |
| --- | --- |
| Computed targets, overrides, sample evidence and exact approval digests | Immutable release package or exact blocker list |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Validate blockers and pin complete specification"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Require every configured measurement, resolved override and current fit disposition. In one transaction freeze lineage, exceptions, selections, report digest, event and command receipt. Stage export files separately and select only a verified complete manifest.

A stale edit or duplicate command cannot replace accepted work. A failed export leaves the last complete version readable; export recovery reads the committed payload.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SM08 | Block release when required measurements, fit decisions or override reviews remain unresolved. | SM-A06 |
| SM09 | Support concurrent designer/reviewer work, retry-safe measurements and atomic specification publication under the common protocol. | SM-A07 |
| SM10 | Export a complete size specification with calculation lineage, overrides, sample evidence, tolerances and fit dispositions. | SM-A08 |
