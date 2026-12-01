# SQLite storage contract

[Schema version 1](schema.sql) contains domain records and the common receipt, audit, job and publication records. Initialise real migrations inside a transaction and enable foreign keys on every connection. The application service checks cross-record invariants that a row schema cannot enforce.

Check that each grade step joins adjacent entries of the pinned size row and that a base size exists before selecting a style revision. Enforce raw-target provenance, exact formula evaluation and required fit-review checks in the application transaction. Validate carry-forward against the new relevant point definition, target, tolerance and observation digests. Display same-value override provenance explicitly.

Use a consistent SQLite backup with its referenced file-digest manifest. Store current selection pointers with expected mutable revisions and record their changes in the same writer transaction as the accepted audit and command receipt. Store a PENDING publication before asynchronous export and switch to READY only when all files have been validated.
