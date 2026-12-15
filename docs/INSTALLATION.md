# Installation

Core product: Project Counsel. Companions (Plannotator, Cloudflare Security
Audit) are optional and independently managed.

## Install with npx (the supported method)

```bash
npx project-counsel
npx project-counsel --local --agent opencode --companions none --yes
npx project-counsel@latest --update --yes
```

Requires Node.js 18+ and network access to the npm registry on first run.
Nothing is installed permanently; `npx` fetches the package to its cache and
runs the installer. Use `@latest` when you want to force the newest published
version instead of a cached one.

The npm package only delivers the CLI wrapper. All installation logic stays in
`install/install.sh` and `install/install.ps1`.

## Direct scripts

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
`--companions plannotator|cloudflare|both|none|existing` (detect and reuse
global/local installs), `--yes`, `--update`,
`--uninstall`, `--help`.

Documented-destination agent ids: `opencode`, `codex`, `claude-code`, `cursor`,
`windsurf`, `gemini-cli`, `github-copilot`, `cline`, `roo-code`.

Also supported: `aider`, `continue`, `sourcegraph-cody`, `tabnine`, `amazon-q`,
`jetbrains-junie`, `kiro`, `trae`, `qwen-code`, `augment-code`, `openhands`,
`devin`, `goose`, `zed`, `void`, `kilo-code`, `crush`, `amp`, `droid`, `replit`,
`antigravity`, `codebuddy`, `iflow-cli`, `codebuff`. Any other simple id uses a
clearly labeled generic fallback path shown in the review step. Full coverage
policy: [`docs/agent-support.md`](agent-support.md).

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
