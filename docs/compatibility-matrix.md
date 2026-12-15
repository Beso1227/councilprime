# Compatibility matrix

Honest status. "Verified" requires an actual test result on the named host and
version. This product ships with static verification only, so host activation
statuses below are **unverified** by default until someone runs
[`tests/README.md`](../tests/README.md) section 2 and records the outcome.

Full policy and rationale: [`docs/agent-support.md`](agent-support.md).

| Agent | Activation mechanism | Level | Cloudflare | Plannotator | Verification |
|---|---|---|---|---|---|
| OpenCode | SKILL.md description | Automatic candidate | Documented upstream | Host-dependent | Unverified |
| OpenAI Codex | `agents/openai.yaml`, implicit invocation | Automatic candidate | Documented upstream | Verify | Unverified |
| Claude Code | Description-based skill activation | Automatic candidate | Documented upstream | Documented | Unverified |
| Cursor | Rules / skills | Recommendation-based | Unverified | Unverified | Unverified |
| Windsurf | Rules | Recommendation-based | Unverified | Unverified | Unverified |
| Gemini CLI | Extension / context | Recommendation-based | Unverified | Unverified | Unverified |
| GitHub Copilot | Custom instructions / agent | Recommendation-based | Unverified | Unverified | Unverified |
| Cline | Rules / instructions | Recommendation-based | Unverified | Unverified | Unverified |
| Roo Code | Custom modes / rules | Recommendation-based | Unverified | Unverified | Unverified |
| Aider | Project instruction files | Manual | Unverified | Unverified | Unverified |
| Continue | `.continue/` rules | Recommendation-based | Unverified | Unverified | Unverified |
| Sourcegraph Cody | Repo instruction/context files | Manual | Unverified | Unverified | Unverified |
| Tabnine | Project rules | Manual | Unverified | Unverified | Unverified |
| Amazon Q Developer | `.amazonq/rules/` | Recommendation-based | Unverified | Unverified | Unverified |
| JetBrains Junie | Project guidance files | Manual | Unverified | Unverified | Unverified |
| Kiro | `.kiro/steering/` | Recommendation-based | Unverified | Unverified | Unverified |
| Trae | Project rules | Manual | Unverified | Unverified | Unverified |
| Qwen Code | Project context files | Manual | Unverified | Unverified | Unverified |
| Augment Code (Auggie) | Project rules | Recommendation-based | Unverified | Unverified | Unverified |
| OpenHands | Workspace instructions | Manual | Unverified | Unverified | Unverified |
| Devin | Knowledge / playbooks | Manual | Unverified | Unverified | Unverified |
| Goose | `.goosehints` | Recommendation-based | Unverified | Unverified | Unverified |
| Zed | Project context | Manual | Unverified | Unverified | Unverified |
| Void | Project rules | Manual | Unverified | Unverified | Unverified |
| Kilo Code | Rules / modes | Manual | Unverified | Unverified | Unverified |
| Crush | Project context file | Manual | Unverified | Unverified | Unverified |
| Amp | Project instruction file | Manual | Unverified | Unverified | Unverified |
| Droid (Factory) | Project configuration | Manual | Unverified | Unverified | Unverified |
| Replit Agent | Project instructions | Manual | Unverified | Unverified | Unverified |
| Google Antigravity | Project guidance files | Manual | Unverified | Unverified | Unverified |
| CodeBuddy | Project rules | Manual | Unverified | Unverified | Unverified |
| iFlow CLI | Project context files | Manual | Unverified | Unverified | Unverified |
| CodeBuff | Repository instruction file | Manual | Unverified | Unverified | Unverified |
| Any other agent | Generic adapter / labeled fallback | Host-dependent | Unverified | Unverified | Unverified |

## Platform support for installers
- Linux: `install/install.sh` / `install/uninstall.sh` (bash).
- macOS: the same shell scripts.
- Windows: `install/install.ps1` / `install/uninstall.ps1` (PowerShell).
- npm delivery: `npx project-counsel ...` on Node.js 18+.

## Legend
- **Verified** — tested on a stated host/version; record version and date.
- **Automatic candidate** — implicit activation is supported by the host's
  documented mechanism, but not tested here.
- **Recommendation-based** — a routing rule exists; selection is not guaranteed.
- **Manual** — a human must select or paste the instructions.
- **Unverified** — no test performed; never claim automatic activation.

## Companion notes
- Cloudflare Security Audit upstream currently documents OpenCode, Claude Code,
  Codex, and Pi/oh-my-pi, with Node.js and Git requirements. Other agents are
  not inferred as supported.
- Plannotator support varies by agent; verify per host.

Update this table only with evidence. Never invent integration paths or
activation support.
