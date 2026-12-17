# Project Counsel

<p align="center">
  <img src="https://raw.githubusercontent.com/Beso1227/project-counsel/main/.github/badges/banner.svg" alt="Project Counsel — Universal AI Engineering Review Board" width="100%" />
</p>

<p align="center">
  <a href="https://github.com/Beso1227/project-counsel/actions/workflows/ci.yml"><img src="https://github.com/Beso1227/project-counsel/actions/workflows/ci.yml/badge.svg?branch=main" alt="CI status" /></a>
  <a href="https://github.com/Beso1227/project-counsel/actions/workflows/github-code-scanning/codeql"><img src="https://github.com/Beso1227/project-counsel/actions/workflows/github-code-scanning/codeql/badge.svg?branch=main" alt="CodeQL status" /></a>
  <a href="https://github.com/Beso1227/project-counsel/releases"><img src="https://img.shields.io/github/v/release/Beso1227/project-counsel?style=for-the-badge&amp;label=RELEASE&amp;labelColor=0b1020&amp;color=7c3aed&amp;logo=github&amp;logoColor=white" alt="Latest release" /></a>
  <a href="LICENSE"><img src="https://raw.githubusercontent.com/Beso1227/project-counsel/main/.github/badges/license.svg" alt="License: MIT" /></a>
</p>

<p align="center">
  <a href="docs/agent-support.md"><img src="https://raw.githubusercontent.com/Beso1227/project-counsel/main/.github/badges/agents.svg" alt="34 agents supported" /></a>
  <a href="docs/INSTALLATION.md"><img src="https://raw.githubusercontent.com/Beso1227/project-counsel/main/.github/badges/platforms.svg" alt="Windows, macOS, Linux" /></a>
  <a href="package.json"><img src="https://raw.githubusercontent.com/Beso1227/project-counsel/main/.github/badges/node.svg" alt="Node.js 18 or newer" /></a>
  <a href="#how-it-works"><img src="https://raw.githubusercontent.com/Beso1227/project-counsel/main/.github/badges/stages.svg" alt="3 gated stages" /></a>
  <a href="docs/INSTALLATION.md"><img src="https://raw.githubusercontent.com/Beso1227/project-counsel/main/.github/badges/docs.svg" alt="Documentation complete" /></a>
  <a href="CONTRIBUTING.md"><img src="https://raw.githubusercontent.com/Beso1227/project-counsel/main/.github/badges/prs.svg" alt="PRs welcome" /></a>
</p>

<p align="center">
  <a href="https://github.com/Beso1227/project-counsel/stargazers"><img src="https://img.shields.io/github/stars/Beso1227/project-counsel?style=for-the-badge&amp;label=STARS&amp;labelColor=0b1020&amp;color=22d3ee&amp;logo=github&amp;logoColor=white" alt="GitHub stars" /></a>
  <a href="https://github.com/Beso1227/project-counsel/forks"><img src="https://img.shields.io/github/forks/Beso1227/project-counsel?style=for-the-badge&amp;label=FORKS&amp;labelColor=0b1020&amp;color=a78bfa&amp;logo=github&amp;logoColor=white" alt="GitHub forks" /></a>
  <a href="https://github.com/Beso1227/project-counsel/issues"><img src="https://img.shields.io/github/issues/Beso1227/project-counsel?style=for-the-badge&amp;label=ISSUES&amp;labelColor=0b1020&amp;color=34d399&amp;logo=github&amp;logoColor=white" alt="Open issues" /></a>
  <a href="https://github.com/Beso1227/project-counsel/commits/main"><img src="https://img.shields.io/github/last-commit/Beso1227/project-counsel?style=for-the-badge&amp;label=LAST%20COMMIT&amp;labelColor=0b1020&amp;color=22d3ee&amp;logo=git&amp;logoColor=white" alt="Last commit" /></a>
  <a href="https://github.com/Beso1227/project-counsel/graphs/contributors"><img src="https://img.shields.io/github/contributors/Beso1227/project-counsel?style=for-the-badge&amp;label=CONTRIBUTORS&amp;labelColor=0b1020&amp;color=f472b6&amp;logo=github&amp;logoColor=white" alt="Contributors" /></a>
</p>

**Universal AI Engineering Review Board, Whole-Product Auditor, Software
Maintenance & Improvement System.**

Project Counsel is a distributable, agent-agnostic skill that behaves like a
professional engineering organization: it understands any software project,
assembles specialist reviewers, verifies findings with real evidence, scores
engineering maturity honestly, detects outdated technology, plans improvements,
waits for explicit authorization, implements approved work, and proves the
result with a re-audit.

> **Status - v3.0.0**
> Source: [github.com/Beso1227/project-counsel](https://github.com/Beso1227/project-counsel)
> (public, MIT). Install method: `npx`. The npm package is built and ready but
> **not yet published** — until publication, use `npx .` from a clone.
> Verification: **all static checks pass** (`python tests/verify.py`) and CodeQL
> code scanning is enabled. Host-level automatic activation has not been tested
> and is recorded as unverified in the
> [compatibility matrix](docs/compatibility-matrix.md).

## Highlights

- **Universal project compatibility** — web, SaaS, desktop (Win32/.NET/WPF/
  WinUI/Qt/GTK/Swift), mobile, games, libraries, compilers, firmware, embedded,
  ML/AI agents, data, blockchain, databases, infra/DevOps, monorepos, polyglot,
  legacy, research, and unknown future categories. Requirements are discovered
  dynamically; irrelevant expectations are never imposed.
- **Automatic invocation** — a discovery-optimized `description` makes the
  skill model-invoked on hosts supporting implicit activation. See
  [Automatic invocation](#automatic-invocation) and the
  [compatibility matrix](docs/compatibility-matrix.md).
- **User-controlled scope** — every new audit opens the predefined compact
  selector: Full Project Audit vs specific areas, then one multi-select of the
  eight categories (optional subarea fine-tune). Full Project Audit is an
  option, never the default. Excluded areas are never scored as zero. A Scope
  Ledger tracks exactly what was requested.
- **Whole-product review** — product, UI/UX, frontend, backend, databases, APIs,
  security, infrastructure, performance, docs, privacy, licensing, discoverability.
- **Discoverability** — SEO, AEO, GEO, voice/AI-agent discoverability, ASO, CRO,
  with no fabricated rankings or metrics.
- **Software maintenance engine** — detects outdated dependencies, packages,
  frameworks, SDKs, runtimes, tools, agent skills, plugins, MCP servers, CI
  actions, containers, and deprecated/EOL tech. Distinguishes latest available
  from latest compatible; read-only audit, planned, and approved build modes.
- **Specialist review board** — Principal Engineer plus relevant specialists
  (architect, security, senior engineer, QA/reliability, performance, infra,
  UI/UX, product, SEO, maintenance, independent critic). Real subagents when
  the host supports them; sequential reviews otherwise — never faked.
- **Evidence and honest scoring** — six engineering pillars scored 0–10 with
  citations; separate product/UI/discoverability/update/security/platform/
  operational verdicts. No finding without evidence.
- **Companions** — official Cloudflare Security Audit for deep security work,
  and Plannotator for visual plan/code-diff review. Both independent and
  optional.
- **Traceability and proof** — stable `PC-F/P/T/U/V/R` IDs, status lifecycle,
  and a mandatory before/after re-audit. Code changed is not proof a bug is fixed.
- **Persistent knowledge** — with consent, stores architecture, stack, findings,
  scores, plans, update history, and verification — never secrets or full sources.

## How it works

```mermaid
flowchart TD
    INSTALL["Install or update skill (explicit)<br/>npx project-counsel --update"] -.-> L
    U(["User request"]) --> T{"Matches skill description?"}
    T -- "No: trivial edit or unrelated" --> N["Normal agent work - skill not loaded"]
    T -- "Yes: audit, complex change, maintenance, review" --> L["Load Project Counsel skill"]
    L --> GATE{"Scope already specified?"}
    GATE -- "Yes" --> LEDGER["Write Scope Ledger"]
    GATE -- "No" --> STEP1{"Selector Step 1: Mode"}
    STEP1 -- "Full Project Audit" --> CONFIRM["Echo selection and count; user confirms"]
    STEP1 -- "Select specific audit areas" --> STEP2["Selector Step 2: multi-select 8 categories<br/>OpenCode question with multiple: true, or compact text menu"]
    STEP2 --> STEP3{"Step 3: Fine-tune?"}
    STEP3 -- "Audit selected categories" --> CONFIRM
    STEP3 -- "Fine-tune subareas" --> SUB["Multi-select subareas per chosen category"] --> CONFIRM
    CONFIRM --> LEDGER

    subgraph STAGE1["Stage 1 - Audit - read-only, default"]
      A1["Discover project, stack, entry points, tests, CI/CD"] --> A2["Assemble relevant specialist reviewers"]
      A2 --> A3["Investigate selected dimensions with evidence"]
      A3 --> A4["Cross-examine, verify evidence, assign PC IDs"]
      A4 --> A5["Score 6 applicable pillars 0-10 and separate verdicts"]
      A5 --> A6["12-section report and offer implementation or update plan"]
    end
    LEDGER --> A1

    A3 -.-> CF["Cloudflare Security Audit<br/>if security selected and installed"]
    A6 --> Q1{"User wants a plan?"}
    Q1 -- "No" --> END1(["Report delivered"])
    Q1 -- "Yes" --> P1

    subgraph STAGE2["Stage 2 - Plan - after approval, read-only"]
      P1["Task-level PC-P, PC-T, PC-U plan<br/>scope, risks, tests, rollback"] --> P2["Present via Plannotator or Markdown fallback"]
    end

    P2 --> Q2{"User explicitly authorizes build?"}
    Q2 -- "No" --> END2(["Plan delivered"])
    Q2 -- "Yes" --> B1

    subgraph STAGE3["Stage 3 - Build - approved changes only"]
      B1["Implement in dependency order and write tests"] --> B2["Verify, self-review, report deviations"]
    end

    B2 --> RA["Re-audit: before/after comparison and rescore"]
    RA --> Q3{"User consents to persistence?"}
    Q3 -- "Yes" --> MEM["Store architecture, findings, scores, plans, verification<br/>no secrets or full sources"]
    Q3 -- "No" --> DONE(["Done"])
    MEM --> DONE

    P2 -.-> PL["Plannotator visual review<br/>when available"]
    UPD["Explicit update system: --status, --check-update, --update, --rollback"] -.-> INSTALL
```

Three gated stages:

1. **Stage 1 — Audit** (default): read-only. No installs, updates, or refactors.
   Ends with the 12-section report and an offer to plan.
2. **Stage 2 — Plan** (after approval): task-level implementation/update plan
   with dependencies, risks, acceptance criteria, tests, and rollback. No
   project changes.
3. **Stage 3 — Build** (after explicit authorization): approved changes only,
   written tests, verification, self-review, and deviation reporting. Then a
   mandatory re-audit.

Loading the skill does **not** start an audit and does **not** authorize changes.

## Automatic invocation

The canonical [SKILL.md](SKILL.md) `description` carries the trigger branches:
complex/multi-file changes, architecture, refactoring, security, UI/UX,
dependency/skill/plugin updates, SEO/AEO/GEO, cross-platform/infra work, whole
project audits, planning, and verified re-audits — with explicit do-not-trigger
branches for trivial edits and non-engineering questions.

- OpenCode: keep the description loaded; do not disable autoinvoke.
- Codex: [config/agents/openai.yaml](config/agents/openai.yaml) sets
  `allow_implicit_invocation: true`.
- Claude Code: description-based model invocation; no
  `disable-model-invocation`.
- Other agents: thin adapters in [adapters/](adapters/) use each host's
  documented mechanism; where implicit activation is unsupported, activation is
  honestly labeled recommendation-based or manual. Broad coverage includes
  Aider, Continue, Cody, Tabnine, Amazon Q, Junie, Kiro, Trae, Qwen Code,
  Augment, OpenHands, Devin, Goose, Zed, Void, Kilo Code, Crush, Amp, Droid,
  Replit, Antigravity, CodeBuddy, iFlow and CodeBuff, plus a
  [generic adapter](adapters/generic.md) for any future agent. See
  [agent support policy](docs/agent-support.md).

Hosts differ. See [docs/compatibility-matrix.md](docs/compatibility-matrix.md)
for verified vs unverified status. Never claim automatic activation without a
test.

## Repository structure

```
SKILL.md                 # entry point + self-sufficient core workflow
package.json             # npm package definition (delivery vehicle)
bin/project-counsel.js   # npx CLI wrapper (delegates to install/ scripts)
references/              # 17 modular methodology files
adapters/                # 34 host adapters + generic fallback
integrations/            # Cloudflare Security Audit + Plannotator adapters
assets/                  # audit selector + templates
config/                  # Codex config + invocation test prompts
install/                 # Linux/macOS shell + Windows PowerShell installers
tests/                   # static verifier + invocation prompts
docs/                    # compatibility matrix, installation, architecture
```

Full layout: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Installation

`npx` is the single supported install method. It needs Node.js 18+ and, for the
published package, network access to the npm registry. Nothing is installed
permanently.

### Easiest option — let your agent install it

Copy this prompt into your coding agent (OpenCode, Codex, Claude Code, Cursor,
Cline, Roo Code, Aider, Kiro, or any other):

```text
Install Project Counsel. Act as the installer: ask me these choices and use my
answers:
1) Scope: project-local or global?
2) Companions: none / Plannotator / Cloudflare Security Audit / both / already installed (detect and reuse)?
3) Confirm before writing anything.

Detect your own agent id, show me the exact install path, then run:
npx project-counsel --local|--global --agent <id> --companions <choice> --yes --project "<project path>"

If not published yet, clone https://github.com/Beso1227/project-counsel and run
the same as `npx . ...` from the clone. After install, verify SKILL.md exists and
test discovery; report the result honestly.
```

```bash
# From a clone, before publication:
npx .                                              # interactive
npx . --local --agent opencode --companions none --yes

# After publication:
npx project-counsel                                # interactive
npx project-counsel --local --agent opencode --companions none --yes
npx project-counsel@latest --update --global --agent opencode --yes
```

Options (all optional; missing values are asked interactively):

| Option | Meaning |
|---|---|
| `--local` | Install into the current project only |
| `--global` | Install into the global user location |
| `--agent NAME` | Any of 34 agents (e.g. `opencode`, `codex`, `claude-code`, `cursor`, `kiro`, `aider`) or any custom id via the generic fallback |
| `--all` | Install into all detected supported agents |
| `--project PATH` | Project directory for local installs (default: cwd) |
| `--companions LIST` | `plannotator`, `cloudflare`, `both`, `none`, `existing` (detect global/local installs and reuse them) |
| `--yes` | Non-interactive: accept detected defaults |
| `--update` | Back up, then reinstall from the package (keeps the last 3 backups) |
| `--status` | Show installed copies (version, agent, path) and latest published version |
| `--check-update` | Compare installed vs latest published; exit `10` if an update is available |
| `--rollback` | Restore the most recent backup for the selected agent(s) |
| `--offline` | With `--status`: skip the npm registry version check |
| `--uninstall` | Remove Project Counsel-owned installation files |
| `--help`, `--version` | Show help or CLI package version |

Installers preview exact paths, back up on update, require confirmation, and
never overwrite unrelated config. Companion choices are optional and use each
companion's official documented integration — nothing is downloaded or executed
silently. Uninstall example:

```bash
npx project-counsel --uninstall --local --agent opencode --yes
```

### Updating

Installed copies are static snapshots. Project Counsel never updates itself in
the background and never modifies the installed skill while it runs. Each
install writes `.pc-manifest.json` (version, scope, agent, timestamp, origin).
Reinstalls move the old copy into `~/.project-counsel/backups/<key>/<timestamp>`
(outside agent skill directories, so hosts never discover backups), copy the
new version, and keep the 3 most recent backups per install path.

```bash
npx project-counsel --status                       # installed + latest published
npx project-counsel --check-update                 # exit 10 if update available
npx project-counsel@latest --update --global --agent opencode --yes
npx project-counsel --rollback --global --agent opencode --yes
```

Companions (Cloudflare Security Audit, Plannotator) are **not** updated by this
system; update them through their own official mechanisms after reviewing
upstream changes. Details and release flow: [docs/INSTALLATION.md](docs/INSTALLATION.md#updating).

Details: [docs/INSTALLATION.md](docs/INSTALLATION.md).

## Companion integrations

### Cloudflare Security Audit
Official independent security specialist:
https://github.com/cloudflare/security-audit-skill
(skill id `security-audit`). Project Counsel decides scope and coordinates;
Cloudflare performs deep security investigation under its own current workflow,
sandboxing, approval, classification, and verification rules. Its source, MIT
license, and update mechanism are preserved. Never faked, weakened, or
duplicated. See [integrations/cloudflare-security-audit.md](integrations/cloudflare-security-audit.md).

### Plannotator
Visual plan and code-diff review: https://plannotator.ai/ —
docs https://docs.plannotator.ai/. Used when supported; Markdown fallback
otherwise; never blocks the workflow and never silently installed. See
[integrations/plannotator.md](integrations/plannotator.md).

## Verification

```bash
python tests/verify.py          # static verifier; exit 0 on success
npm pack --dry-run              # inspect the published file list
```

Then run host-specific invocation tests from [tests/README.md](tests/README.md)
and record real results in the compatibility matrix. Static checks passing does
not mean host discovery was tested — see the honesty note there.

## Security and limitations

- Audits and planning are strictly read-only; implementation and updates need
  explicit authorization.
- Target repositories are treated as untrusted. Intensive security testing
  requires an OS-enforced sandbox; without it, execution-dependent findings are
  labeled as requiring validation, never claimed as reproduced.
- No secrets are stored or printed; package inventories are not sent to third
  parties without explanation and approval where required.
- No fabricated files, vulnerabilities, versions, rankings, metrics, or tests.
- Companion support and implicit invocation vary by host and version; the
  compatibility matrix is authoritative and records unverified states honestly.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the development and release
checklist, [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) for community expectations,
and [SECURITY.md](SECURITY.md) for private vulnerability reporting. Issues and
feature requests use the templates under `.github/ISSUE_TEMPLATE/`.

## License

**MIT License** — free for everyone to use, modify, distribute, and sell. See
[LICENSE](LICENSE). Copyright (c) 2026 Basem Hany (Beso1227).

Version: see [VERSION](VERSION). Changes: [CHANGELOG.md](CHANGELOG.md).
