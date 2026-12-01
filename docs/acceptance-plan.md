# SeamLedger acceptance plan

## Independent checker

Use a direct sum across positions rather than the production prefix walk. Evaluate the affine DAG with separately implemented rational substitution and independently recompute approval digests and tolerance inclusion. Cover signed increments, fraction precision failures, inclusive boundaries and scoped invalidation.

## Source catalogue

| Case | Planned check | Observed evidence |
| --- | --- | --- |
| SM-A01 | Import duplicated size IDs, cyclic derived points, contradictory bounds and an unsupported unit precision. Invalid style revisions cannot be published. | NOT RUN |
| SM-A02 | Compare 300 generated grade tables against a separate direct-sum calculator. A base target of 1,000 units and step +20 gives adjacent targets 980 and 1,020. Check inclusive tolerance boundaries exactly. | NOT RUN |
| SM-A03 | Evaluate small affine DAGs independently using fractions, including a half-unit final result that must return PRECISION_REQUIRED rather than round silently. | NOT RUN |
| SM-A04 | Set a reviewed override, change its underlying grade rule and inspect the delta. The override remains present and requires review; other unaffected size approvals remain valid. | NOT RUN |
| SM-A05 | A sample inside every numeric tolerance still needs a fit decision. Missing observations cannot pass, and ACCEPTED_EXCEPTION requires a reason and reviewer. | NOT RUN |
| SM-A06 | Attempt release with a missing point, stale approval and unresolved override. Resolve each blocker and verify the published package pins the reviewed inputs. | NOT RUN |
| SM-A07 | Race two designer edits and retry an observation after a lost response. Only current revisions commit and interrupted publication preserves the last complete specification. | NOT RUN |
| SM-A08 | Reconstruct the size table and approval coverage from the package using the independent calculator and compare exact targets, tolerances and exceptions. | NOT RUN |

## Browser walkthrough

A fictional Tiruppur workshop develops a lightweight overshirt. A Bengaluru reviewer compares sizes S, M and L after the base chest target changes, then checks which fit decisions can be carried forward. Open two local windows with separate actors. Follow the example from input preview through review to the immutable report, then open the report’s evidence references. Ask the other actor to change the same draft before submitting a stale action. The first accepted revision stays selected and the second receives VERSION_CONFLICT with a current revision.

## Failure and recovery walkthrough

Install barriers before and after the writer commit. Terminate the process at each barrier, reopen the workspace and compare the persisted domain revision, audit and receipt with the committed boundary. Retry with the original command ID and payload, then deliberately change the payload. A matching retry reproduces the original outcome, and the changed payload produces COMMAND_CONFLICT. Repeat around manifest selection and verify the last complete export. Use a controlled clock where a rule depends on time.

## Evidence

Implementation must provide executable per-case commands. Retain fixture seed and bytes, input SHA-256, software revision, rules/configuration, actual command, expected result, observed result and stable evidence path. Mark PASSED, FAILED or NOT RUN. Run each defined performance fixture five times, report median, slowest and peak memory, and retain failures. These static fixtures do not establish measured results.
