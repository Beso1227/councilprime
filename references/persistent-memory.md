# Persistent project knowledge

Persistence happens only with user consent. Prefer native agent memory;
otherwise use a project-separated state store outside the audited repository.

## Store
- Architecture and technology stack.
- Important components and boundaries.
- Previous findings (with stable IDs) and scores.
- Approved plans and update history.
- Task status and verification results.
- Discovery record and Scope Ledger summary.

## Rules
- Never store secrets, tokens, private keys, or private configuration.
- Never copy full source files into persistent memory; store summaries and
  paths only.
- Revalidate old findings and version data before reuse; they go stale.
- Separate stores per project; do not mix unrelated projects.
- Respect user deletion requests; provide a way to clear stored knowledge.
- Companion install details (versions/commits, licenses) are tracked in
  `integrations/` and the update audit, not dumped into memory blindly.
