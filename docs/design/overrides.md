# Reviewed overrides and revision impact

## Contract

| Input | Output |
| --- | --- |
| Prior approved override plus old/new raw and effective target lineage | Preserved override and precise review impact list |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Compare raw targets and retain reviewed exceptions"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Keep each override value, reason and approved raw-target input digest. Compare new raw targets against the reviewed source. Recalculate dependent points using the effective reviewed overrides under the selected precedence, then identify every changed point and its approval digest inputs.

An affected override remains visible as pending review; it never silently disappears. Unrelated size approvals remain eligible for explicit carry-forward.

Compute the relevant point-definition digest from the definition and derivation inputs that actually apply to the selected size. The M target uses no M-to-L step, while the L target does. Keep display labels and unrelated grade steps outside that digest. Compare point definition, effective target, tolerance and observation digests one by one in the impact view. A changed relevant input requests review even when the effective target is numerically unchanged, as can happen when an override preserves the value after a raw grade change.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SM04 | Preserve reviewed overrides and show their conflict or difference when the underlying base or grade rule changes. | SM-A04 |
| SM07 | Preview revision impacts across all sizes and invalidate only approvals whose pinned inputs change. | SM-A04, SM-A06 |
