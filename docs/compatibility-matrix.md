# Compatibility matrix

Honest status. "Verified" requires an actual test result on the named
host/version. This product ships with static verification only, so host
activation statuses below are **unverified** by default until someone runs
`tests/README.md` section 2 and records the outcome.

| Agent | Implicit skill activation | Installation | Subagents | Cloudflare companion | Plannotator | Verification |
|---|---|---|---|---|---|---|
| OpenCode | Model-invoked via SKILL.md description; keep enabled | Project-local / global via `install/` | Native mechanism where supported | Documented by upstream | Host-dependent | Unverified |
| OpenAI Codex | `allow_implicit_invocation: true` via `config/agents/openai.yaml` | Project-local / global | Host-dependent | Documented by upstream | Verify | Unverified |
| Claude Code | Description-based model invocation | Project-local / global | Native subagents where supported | Documented by upstream | Documented | Unverified |
| Cursor | Rules/skills mechanism; may be recommendation-based | Project-local | Host-dependent | Unverified | Unverified | Unverified |
| Windsurf | Rules mechanism; may be recommendation-based | Project-local | Host-dependent | Unverified | Unverified | Unverified |
| Gemini CLI | Extension/skill/context mechanism; verify | Project-local / global | Host-dependent | Unverified | Unverified | Unverified |
| GitHub Copilot | Varies by surface; verify | Project-local | Host-dependent | Unverified | Unverified | Unverified |
| Cline | Rules/instructions; likely recommendation-based | Project-local | Host-dependent | Unverified | Unverified | Unverified |
| Roo Code | Custom modes/rules; likely recommendation-based | Project-local | Host-dependent | Unverified | Unverified | Unverified |

## Platform support for installers
- Linux: `install/install.sh` / `install/uninstall.sh` (bash).
- macOS: same shell scripts (bash).
- Windows: `install/install.ps1` / `install/uninstall.ps1` (PowerShell).

## Legend
- **Verified** — tested on a stated host/version; record version + date.
- **Partial** — works through a documented fallback (rule/manual selection).
- **Unverified** — no test performed; do not claim automatic activation.

## Companion notes
- Cloudflare Security Audit upstream currently documents OpenCode, Claude Code,
  Codex, and Pi/oh-my-pi, with Node.js and Git requirements. Other agents are
  not inferred as supported.
- Plannotator support varies by agent; verify per host.

Update this table only with evidence. Never invent integration paths or
activation support.
