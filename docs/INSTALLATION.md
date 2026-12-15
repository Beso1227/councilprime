# Installation

Core product: Project Counsel. Companions (Plannotator, Cloudflare Security
Audit) are optional and independently managed.

## Quick start (interactive)

Linux / macOS:
```bash
bash install/install.sh
```
Windows (PowerShell):
```powershell
powershell -ExecutionPolicy Bypass -File install\install.ps1
```

The installer walks through agent selection, scope, companions, an installation
review with exact paths, then confirmation. It backs up existing installs on
`--update`, never overwrites unrelated config, and prints official companion
instructions without downloading anything silently.

## Non-interactive

```bash
bash install/install.sh --local --agent opencode --companions none --yes
bash install/install.sh --global --all --companions both --yes
bash install/install.sh --local --project /path/to/repo --agent codex --yes
```
PowerShell equivalents use `-Local`, `-Global`, `-Agent`, `-All`, `-Project`,
`-Companions`, `-Yes`.

## Options
`--local` / `--global` (scope), `--agent NAME`, `--all`, `--project PATH`,
`--companions plannotator|cloudflare|both|none`, `--yes`, `--update`,
`--uninstall`, `--help`.

Supported agent ids: `opencode`, `codex`, `claude-code`, `cursor`, `windsurf`,
`gemini-cli`, `github-copilot`, `cline`, `roo-code`.

## Update
Backs up the existing install, then reinstalls the canonical skill. Companions
update through their own official mechanisms after upstream review. No
automatic companion updates.

## Uninstall
```bash
bash install/uninstall.sh --local --agent opencode
powershell -ExecutionPolicy Bypass -File install\uninstall.ps1 -Local -Agent opencode
```
Removes only directories that contain the shipped `SKILL.md`. Never deletes
shared parents, user-managed skills, or companion files.

## Automatic invocation
The canonical `SKILL.md` description is the discovery mechanism. For Codex,
`config/agents/openai.yaml` sets implicit invocation true. If your host denies
the `skill` permission or requires approval, the installer will not silently
override it — grant permission through the host's normal settings. See
`references/automatic-invocation.md` and `docs/compatibility-matrix.md`.

## Verification
Run `python tests/verify.py`, then perform host-specific invocation tests from
`tests/README.md` and record results in `docs/compatibility-matrix.md`.
