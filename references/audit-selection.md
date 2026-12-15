# Audit selection

Mandatory interactive gate before any new audit or maintenance assessment.
Full Project Audit is never automatic.

## Required interface

Present exactly two top-level options (see `assets/audit-selector.md`):

- **Option 1 — Full Project Audit.** Every applicable dimension of the
  discovered product, with new dimensions introduced as discovered.
- **Option 2 — Select Specific Audit Areas.** A categorized multi-select
  checklist.

## Categories and subcategories

- **Product & Business:** product functionality, business logic, feature
  completeness, user workflows, product readiness.
- **UI & UX:** visual design, UX, usability, design systems, frontend,
  responsive design, accessibility, navigation and interactions.
- **Engineering:** architecture, code quality, backend, APIs, database,
  security, reliability, testing, performance, scalability.
- **Platforms:** Windows, Linux, macOS, Android, iOS, cross-platform,
  hardware/embedded, packaging and installation.
- **Infrastructure:** hosting, servers, cloud, networking, containers, CI/CD,
  deployment, monitoring, disaster recovery.
- **SEO & Growth:** technical/on-page/content/local/international/e-commerce
  SEO, AEO, GEO, AI discoverability, voice search, ASO, social discoverability,
  CRO, analytics.
- **Maintenance & Updates:** outdated dependencies, packages/libraries,
  frameworks, SDKs, runtimes, compilers, dev tools, agent skills, plugins,
  extensions, MCP servers, Docker images, CI deps, infra components, deprecated
  tech, security updates, full update assessment.
- **Other:** documentation, developer experience, localization, privacy,
  licensing, compliance, custom project-specific assessments.

## Behavior

- Support multiple selections, select-entire-category, individual
  subcategories, clear, back, and confirm.
- Display the number of selected areas.
- Use native multi-select controls where the host supports them; otherwise a
  numbered conversational menu.
- Never require typing a custom scope. An optional custom objective may be
  offered but is never mandatory.
- Do not begin investigation until the user confirms.

## Scope Ledger

On confirmation, create a ledger (`assets/scope-ledger-template.md`) recording:
requested dimensions, supporting dependencies allowed, excluded areas,
unavailable tools, and approved additions.

Rules:
- Excluded dimensions are not scored and are reported as Out of Scope, never 0.
- Investigate a supporting dependency only when the selected scope requires it.
- A focused assessment is never presented as a complete project audit.
- New dimensions discovered mid-audit are added only with user approval and
  logged as "approved additions."
