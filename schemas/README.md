# Structured contracts

JSON Schema 2020-12 describes file and request shape.

- [command.schema.json](command.schema.json) defines version 1 command envelope.
- [manifest.schema.json](manifest.schema.json) defines immutable publication manifest.
- [style.schema.json](style.schema.json) defines seamledger style and target definitions.
- [sample-observation.schema.json](sample-observation.schema.json) defines seamledger sample observation.
- [fit-decision.schema.json](fit-decision.schema.json) defines seamledger fit decision.
- [target-expectation.schema.json](target-expectation.schema.json) defines seamledger hand-derived target and review expectations.

The service checks unique size and point IDs, one ordered adjacent step per pair and primitive point, integer representability, bounds, acyclicity, and current approval digests. MEASURED requires a numeric value and MISSING requires null. An override must name a primitive point and a known size.

Validate canonical integer strings against storage bounds. File manifests use workspace-relative normalised paths, reject dot segments, path traversal, duplicate paths and symlinks, and verify byte counts and actual SHA-256 before selection.
