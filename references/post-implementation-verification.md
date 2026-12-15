# Post-implementation re-audit (mandatory)

After implementation or approved updates, return to audit mode and prove the
result. Code changes are not evidence a problem is fixed.

## Procedure
1. Reinspect the affected components with a fresh read.
2. Compare against the original baseline (findings and scores from Stage 1).
3. Verify each original problem is actually resolved.
4. Verify updated versions match the approved plan (manifests, lockfiles).
5. Run appropriate safe tests and builds; use the documented isolation boundary
   for target-controlled execution.
6. Check for regressions in adjacent components.
7. Identify newly introduced problems and assign new finding IDs.
8. Recalculate only the applicable pillars.
9. Produce a before/after report with evidence and final statuses.

## Outcomes
- Verified — original problem resolved, no regression, tests pass.
- Partially completed — some criteria met; list remaining gaps.
- Failed verification — problem persists or regression introduced; do not mark
  fixed; recommend next action.

## Rules
- Read-only during re-audit except for authorized fixes in a new Build cycle.
- Cite evidence for every claim; never assume success from a diff.
- Update the traceability ledger and persisted knowledge (with consent).
