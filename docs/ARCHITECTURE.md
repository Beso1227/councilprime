# Architecture

One canonical methodology, many thin adapters, two independent companions.

```
Project Counsel/
├── SKILL.md                      # Canonical entry point + self-sufficient core
├── README.md LICENSE VERSION CHANGELOG.md
├── references/                   # Modular methodology (progressive disclosure)
│   ├── automatic-invocation.md   # discovery config per host
│   ├── audit-selection.md        # mandatory scope selector + ledger
│   ├── project-discovery.md      # dynamic repo/stack mapping
│   ├── whole-product-inspection.md
│   ├── engineering-assessments.md# six pillars + 12-section report
│   ├── ui-ux.md
│   ├── seo-aeo-geo.md
│   ├── software-maintenance.md   # update engine, 3 modes
│   ├── security.md               # native fallback + coordination
│   ├── specialist-roles.md       # review board
│   ├── subagent-orchestration.md
│   ├── evidence-verification.md
│   ├── planning.md               # Stage 2
│   ├── implementation.md         # Stage 3
│   ├── persistent-memory.md
│   ├── traceability.md           # PC-F/P/T/U/V/R IDs
│   └── post-implementation-verification.md
├── adapters/                     # Thin host mappings; no methodology divergence
│   └── opencode, codex, claude-code, cursor, windsurf, gemini-cli,
│       github-copilot, cline, roo-code
├── integrations/                 # Independent companions (adapters around them)
│   ├── cloudflare-security-audit.md
│   └── plannotator.md
├── assets/                       # Selector + ledger/finding/report/plan templates
├── config/
│   ├── agents/openai.yaml        # Codex implicit invocation
│   └── invocation-tests.yaml     # representative prompts
├── install/                      # Safe installers/uninstallers (sh + ps1)
├── tests/                        # Static verifier + invocation prompts
└── docs/                         # Compatibility matrix, installation, architecture
```

## Design rules
- **Source of truth:** `SKILL.md` description triggers discovery; core workflow
  survives even if references are unavailable. References add depth, never
  contradict the core.
- **Progressive disclosure:** load only references the selected scope needs.
- **Thin adapters:** each adapter points to `SKILL.md` and documents the host's
  native mechanism + honest verification status. No second trigger list.
- **Companion independence:** Cloudflare Security Audit and Plannotator are
  never rewritten, silently installed, or auto-updated.
- **Safety gates:** read-only Audit, approval-gated Plan, authorized Build,
  proof-based Re-audit. Scope Ledger prevents scoring excluded areas.
