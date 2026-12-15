# Subagent orchestration

Inspect the selected host's actual subagent capabilities before delegating.
Never claim subagents were spawned when they were not.

## When available
- Assign distinct responsibilities to specialist agents; divide by module or
  technical domain, not one agent per file without reason.
- Run independent investigations in parallel where the host supports it.
- Avoid duplicate investigation; give each agent a disjoint scope and the same
  evidence standard.
- Respect host concurrency limits.
- Require structured, evidence-backed reports (findings with IDs, labels,
  locations, severity, fixes).
- Collect all findings before finalization, then cross-examine centrally.

## Delegation template (per subagent)
- Role and objective.
- Disjoint file/domain scope.
- Selected scope cross-reference (do not investigate excluded dimensions).
- Evidence standard and label vocabulary.
- Output schema: finding ID, claim, label, location, evidence, severity, fix.
- Read-only boundary for audits; explicit authorization boundary for builds.

## When unavailable
Conduct sequential specialist reviews in the main agent. State plainly that
subagents were unavailable and reviews were sequential. The methodology is
unchanged; only execution differs.

## Cross-examination
Central consolidation, dedup, conflict resolution, file-reference checks,
challenge of critical claims and proposed complexity. Preserve genuine
disagreements in the report. See `evidence-verification.md`.
