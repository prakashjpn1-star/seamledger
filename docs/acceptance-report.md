# Acceptance evidence

This is the design baseline. Each check is scheduled for the application implementation stage. Store the actual command, input/build digests, seed, expected result, observed result and evidence path when a check is run. Use the [evidence schema](../schemas/shared/acceptance-evidence.schema.json).

| Check | Required result | Status | Observed evidence |
| --- | --- | --- | --- |
| SM-A01 | Import duplicated size IDs, cyclic derived points, contradictory bounds and an unsupported unit precision. Invalid style revisions cannot be published. | NOT RUN | Pending implementation |
| SM-A02 | Compare 300 generated grade tables against a separate direct-sum calculator. A base target of 1,000 units and step +20 gives adjacent targets 980 and 1,020. Check inclusive tolerance boundaries exactly. | NOT RUN | Pending implementation |
| SM-A03 | Evaluate small affine DAGs independently using fractions, including a half-unit final result that must return PRECISION_REQUIRED rather than round silently. | NOT RUN | Pending implementation |
| SM-A04 | Set a reviewed override, change its underlying grade rule and inspect the delta. The override remains present and requires review; other unaffected size approvals remain valid. | NOT RUN | Pending implementation |
| SM-A05 | A sample inside every numeric tolerance still needs a fit decision. Missing observations cannot pass, and ACCEPTED_EXCEPTION requires a reason and reviewer. | NOT RUN | Pending implementation |
| SM-A06 | Attempt release with a missing point, stale approval and unresolved override. Resolve each blocker and verify the published package pins the reviewed inputs. | NOT RUN | Pending implementation |
| SM-A07 | Race two designer edits and retry an observation after a lost response. Only current revisions commit and interrupted publication preserves the last complete specification. | NOT RUN | Pending implementation |
| SM-A08 | Reconstruct the size table and approval coverage from the package using the independent calculator and compare exact targets, tolerances and exceptions. | NOT RUN | Pending implementation |

For performance, record the actual desktop, interpreter, fixture size and shape, configured limits, five runs, the median, slowest result and peak RSS. Preserve failures and interrupted runs with their status. Commands and evidence remain pending until the runtime and independent checker exist.
