#!/usr/bin/env bash
# Project Counsel — universal installer (Linux / macOS)
# Safe by default: previews paths, backs up existing installs, never touches
# unrelated config. Companion installation is user-controlled and uses each
# companion's official documented integration (never silent downloads).
set -euo pipefail

VERSION="1.0.0"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# ---- logging ---------------------------------------------------------------
log()  { printf '[PC] %s\n' "$*"; }
warn() { printf '[PC] WARNING: %s\n' "$*" >&2; }
err()  { printf '[PC] ERROR: %s\n' "$*" >&2; }
die()  { err "$*"; exit 1; }
hr()   { printf '────────────────────────────────────────────\n'; }

# ---- arguments -------------------------------------------------------------
SCOPE=""; AGENT=""; ALL=0; PROJECT="$PWD"; COMPANIONS=""; ASSUME_YES=0
UPDATE=0; UNINSTALL=0; HELP=0
while [ $# -gt 0 ]; do
  case "$1" in
    --local)     SCOPE="local"; shift ;;
    --global)    SCOPE="global"; shift ;;
    --agent)     AGENT="${2:-}"; shift 2 ;;
    --all)       ALL=1; shift ;;
    --project)   PROJECT="${2:-}"; shift 2 ;;
    --companions) COMPANIONS="${2:-}"; shift 2 ;;
    --yes)       ASSUME_YES=1; shift ;;
    --update)    UPDATE=1; shift ;;
    --uninstall) UNINSTALL=1; shift ;;
    --help|-h)   HELP=1; shift ;;
    *) warn "Unknown option: $1"; shift ;;
  esac
done

if [ "$HELP" -eq 1 ]; then
  cat <<EOF
Project Counsel installer v$VERSION

Usage: install.sh [options]
  --local              Install into the current project only
  --global             Install into the global user location
  --agent NAME         Target one agent (see supported list below)
  --all                Target all detected supported agents
  --project PATH       Project directory for local installs (default: cwd)
  --companions LIST    plannotator | cloudflare | both | none | existing
  --yes                Non-interactive: accept detected defaults
  --update             Back up then reinstall (safe update)
  --uninstall          Remove Project Counsel-owned files (see uninstall.sh)
  --help               Show this help

Supported agents (documented destinations):
  opencode codex claude-code cursor windsurf gemini-cli
  github-copilot cline roo-code

Also supported: aider continue sourcegraph-cody tabnine amazon-q
jetbrains-junie kiro trae qwen-code augment-code openhands devin goose zed
void kilo-code crush amp droid replit antigravity codebuddy iflow-cli codebuff
Any other simple id uses a clearly labeled generic fallback path shown for
review. See docs/agent-support.md.

All destinations follow each agent's documented skill/rules convention and
are shown for review before any file is written. Companion installs print
official instructions; nothing is downloaded or executed silently.
EOF
  exit 0
fi

if [ "$UNINSTALL" -eq 1 ]; then
  exec bash "$SRC/install/uninstall.sh" ${SCOPE:+--$SCOPE} ${AGENT:+--agent "$AGENT"} \
       ${PROJECT:+--project "$PROJECT"} ${ASSUME_YES:+--yes}
fi

hr
log "PROJECT COUNSEL — UNIVERSAL INSTALLER v$VERSION"
hr

# ---- agent catalog ---------------------------------------------------------
# Destinations follow documented conventions. Verify against current agent docs;
# override with --project for local installs. Each entry: id|display|global_base
AGENTS=(
  "opencode|OpenCode|$HOME/.config/opencode/skills"
  "codex|OpenAI Codex|$HOME/.codex/skills"
  "claude-code|Claude Code|$HOME/.claude/skills"
  "cursor|Cursor|$HOME/.cursor/rules"
  "windsurf|Windsurf|$HOME/.codex/windsurf/rules"
  "gemini-cli|Gemini CLI|$HOME/.gemini/skills"
  "github-copilot|GitHub Copilot|$HOME/.config/github-copilot/skills"
  "cline|Cline|$HOME/.cline/rules"
  "roo-code|Roo Code|$HOME/.roo/rules"
)

# Broad coverage. Each entry: id|detection-command (best effort). For any id
# not in AGENTS, a clearly labeled generic fallback path is used and shown in
# the review step. Never claim a documented path without verifying it.
EXTRA_AGENTS=(
  "aider|aider"
  "continue|continue"
  "sourcegraph-cody|cody"
  "tabnine|tabnine"
  "amazon-q|q"
  "jetbrains-junie|junie"
  "kiro|kiro"
  "trae|trae"
  "qwen-code|qwen"
  "augment-code|auggie"
  "openhands|openhands"
  "devin|devin"
  "goose|goose"
  "zed|zed"
  "void|void"
  "kilo-code|kilo"
  "crush|crush"
  "amp|amp"
  "droid|droid"
  "replit|replit"
  "antigravity|antigravity"
  "codebuddy|codebuddy"
  "iflow-cli|iflow"
  "codebuff|codebuff"
)

detect_agents() {
  local out=""
  for row in "${AGENTS[@]}"; do
    local id="${row%%|*}"
    case "$id" in
      opencode)   command -v opencode >/dev/null 2>&1 && out="$out $id" ;;
      codex)      command -v codex >/dev/null 2>&1 && out="$out $id" ;;
      claude-code)command -v claude >/dev/null 2>&1 && out="$out $id" ;;
      cursor)     command -v cursor >/dev/null 2>&1 && out="$out $id" ;;
      windsurf)   [ -d "$HOME/.codex" ] && out="$out $id" ;;
      gemini-cli) command -v gemini >/dev/null 2>&1 && out="$out $id" ;;
      github-copilot) command -v copilot >/dev/null 2>&1 && out="$out $id" ;;
      cline)      [ -d "$HOME/.cline" ] && out="$out $id" ;;
      roo-code)   [ -d "$HOME/.roo" ] && out="$out $id" ;;
    esac
  done
  for row in "${EXTRA_AGENTS[@]}"; do
    local id="${row%%|*}" cmd="${row##*|}"
    command -v "$cmd" >/dev/null 2>&1 && out="$out $id"
  done
  printf '%s' "$out"
}

display_for() {
  local id="$1" rest
  for row in "${AGENTS[@]}"; do
    [ "${row%%|*}" = "$id" ] && { rest="${row#*|}"; printf '%s' "${rest%%|*}"; return; }
  done
  printf '%s' "$id"
}
global_base() {
  local id="$1"
  for row in "${AGENTS[@]}"; do [ "${row%%|*}" = "$id" ] && { printf '%s' "${row##*|}"; return; }; done
  printf '%s/.config/%s/skills' "$HOME" "$id"
}

dest_for() {
  local id="$1"
  if [ "$SCOPE" = "global" ]; then
    printf '%s/project-counsel' "$(global_base "$id")"
  else
    # Project-local: agent-specific skill/rules folder under the project.
    case "$id" in
      opencode)   printf '%s/.opencode/skills/project-counsel' "$PROJECT" ;;
      codex)      printf '%s/.codex/skills/project-counsel' "$PROJECT" ;;
      claude-code)printf '%s/.claude/skills/project-counsel' "$PROJECT" ;;
      cursor)     printf '%s/.cursor/rules/project-counsel' "$PROJECT" ;;
      windsurf)   printf '%s/.windsurf/rules/project-counsel' "$PROJECT" ;;
      gemini-cli) printf '%s/.gemini/skills/project-counsel' "$PROJECT" ;;
      github-copilot) printf '%s/.github/skills/project-counsel' "$PROJECT" ;;
      cline)      printf '%s/.cline/rules/project-counsel' "$PROJECT" ;;
      roo-code)   printf '%s/.roo/rules/project-counsel' "$PROJECT" ;;
      *)          printf '%s/.agents/%s/project-counsel' "$PROJECT" "$id" ;;
    esac
  fi
}

is_catalog_agent() { for row in "${AGENTS[@]}"; do [ "${row%%|*}" = "$1" ] && return 0; done; return 1; }
valid_agent() {
  for row in "${AGENTS[@]}"; do [ "${row%%|*}" = "$1" ] && return 0; done
  for row in "${EXTRA_AGENTS[@]}"; do [ "${row%%|*}" = "$1" ] && return 0; done
  [[ "$1" =~ ^[a-z0-9][a-z0-9-]*$ ]] && return 0
  return 1
}

# ---- companion detection (global and project-local) ------------------------
CF_DIRS=(
  "$HOME/.agents/skills/security-audit"
  "$HOME/.config/opencode/skills/security-audit"
  "$HOME/.claude/skills/security-audit"
  "$HOME/.codex/skills/security-audit"
  "$HOME/.gemini/skills/security-audit"
  "$HOME/.opencode/skills/security-audit"
  "$PROJECT/.agents/skills/security-audit"
  "$PROJECT/.claude/skills/security-audit"
  "$PROJECT/.codex/skills/security-audit"
  "$PROJECT/.opencode/skills/security-audit"
)
detect_cloudflare() {
  local d
  for d in "${CF_DIRS[@]}"; do [ -f "$d/SKILL.md" ] && { printf '%s' "$d"; return 0; }; done
  return 1
}
detect_plannotator() {
  local exe d
  exe="$(command -v plannotator 2>/dev/null || true)"
  [ -n "$exe" ] && { printf '%s' "$exe"; return 0; }
  for d in "$HOME/.plannotator" "$PROJECT/.plannotator" "$HOME/.config/plannotator" "$PROJECT/.config/plannotator"; do
    [ -e "$d" ] && { printf '%s' "$d"; return 0; }
  done
  return 1
}
pl_guidance() {
  log "Plannotator: https://plannotator.ai/  docs: https://docs.plannotator.ai/"
  log "Install using its official documented integration for your agent."
  log "Project Counsel does not download or execute it automatically."
}
cf_guidance() {
  log "Cloudflare Security Audit: https://github.com/cloudflare/security-audit-skill"
  log "Official skill dir: .../tree/main/skills/security-audit (skill id: security-audit)"
  log "Verify source, preserve MIT license/notices, record upstream commit."
  log "Do not replace an existing user-owned security-audit without permission."
}

# ---- selections ------------------------------------------------------------
if [ "$ALL" -eq 1 ]; then
  TARGETS="$(detect_agents)"
elif [ -n "$AGENT" ]; then
  valid_agent "$AGENT" || die "Unsupported agent: $AGENT"
  TARGETS=" $AGENT"
elif [ "$ASSUME_YES" -eq 1 ]; then
  TARGETS="$(detect_agents)"
  [ -z "$TARGETS" ] && die "No agents detected; use --agent NAME"
else
  echo "STEP 1 — SELECT CODING AGENT"
  echo " [1] Detect installed agents   [2] Select manually   [3] All detected"
  read -r -p "Choice: " c
  case "$c" in
    1|3) TARGETS="$(detect_agents)" ;;
    2)
      echo "Supported: ${AGENTS[*]%%|*}"
      read -r -p "Agent id(s), space separated: " TARGETS ;;
    *) die "Invalid choice" ;;
  esac
  echo "STEP 2 — INSTALLATION SCOPE"
  read -r -p "[1] Project-Local  [2] Global: " c
  [ "$c" = "2" ] && SCOPE="global" || SCOPE="local"
  echo "STEP 3 — COMPANIONS"
  echo " [1] Plannotator  [2] Cloudflare Security Audit  [3] Both"
  echo " [4] Skip  [5] Already installed (detect and reuse, global or local)"
  read -r -p "Choice: " c
  case "$c" in
    1) COMPANIONS="plannotator" ;; 2) COMPANIONS="cloudflare" ;;
    3) COMPANIONS="both" ;; 5) COMPANIONS="existing" ;; *) COMPANIONS="none" ;;
  esac
fi

[ -z "$SCOPE" ] && SCOPE="local"
[ -z "$TARGETS" ] && die "No agents selected"
[ -z "$COMPANIONS" ] && COMPANIONS="none"

# ---- review ----------------------------------------------------------------
hr
log "STEP 5 — INSTALLATION REVIEW"
log "Source:      $SRC"
log "Scope:       $SCOPE"
log "Companions:  $COMPANIONS"
log "Auto-invoke: strongest documented mechanism (see adapters/)"
log "Targets:"
for id in $TARGETS; do
  valid_agent "$id" || { warn "Skipping unsupported agent: $id"; continue; }
  log "  - $(display_for "$id") -> $(dest_for "$id")"
  is_catalog_agent "$id" || log "      (generic fallback — verify against this agent's docs)"
done
hr
if [ "$ASSUME_YES" -ne 1 ]; then
  read -r -p "Confirm installation? [y/N] " ans
  case "$ans" in y|Y|yes|YES) ;; *) log "Cancelled."; exit 0 ;; esac
fi

# ---- install core -----------------------------------------------------------
install_one() {
  local id="$1" dest; dest="$(dest_for "$id")"
  log "Installing Project Counsel for $(display_for "$id") -> $dest"
  is_catalog_agent "$id" || warn "Generic fallback path — verify against the agent's docs."
  if [ "$UPDATE" -eq 1 ] && [ -e "$dest" ]; then
    local bak="${dest}.pc-bak.$(date +%s)"
    mv "$dest" "$bak" && log "  Backup: $bak"
  fi
  mkdir -p "$dest"
  # Copy canonical skill + methodology + assets. No symlinks into a dev clone.
  cp "$SRC/SKILL.md" "$dest/SKILL.md"
  cp -R "$SRC/references" "$SRC/adapters" "$SRC/integrations" "$SRC/assets" "$dest/"
  if [ "$id" = "codex" ]; then
    codex_base="$(dirname "$(dirname "$dest")")"
    adir="$codex_base/agents"
    yaml="$adir/openai.yaml"
    marker="$adir/.pc-managed-openai-yaml"
    if [ -e "$yaml" ]; then
      warn "Existing agents/openai.yaml preserved; implicit invocation needs manual config."
    else
      mkdir -p "$adir"
      cp "$SRC/config/agents/openai.yaml" "$yaml"
      printf 'project-counsel\n' > "$marker"
      log "  Implicit invocation enabled via agents/openai.yaml"
    fi
  fi
  log "  Done."
}
for id in $TARGETS; do valid_agent "$id" && install_one "$id"; done

# ---- companions (official, user-controlled, no silent downloads) ------------
if [ "$COMPANIONS" = "existing" ]; then
  hr
  log "COMPANIONS — detecting existing installations (global and local)"
  cf="$(detect_cloudflare || true)"; pl="$(detect_plannotator || true)"
  if [ -n "$cf" ]; then log "Cloudflare Security Audit: found at $cf — reusing"
  else log "Cloudflare Security Audit: not detected"; cf_guidance; fi
  if [ -n "$pl" ]; then log "Plannotator: found at $pl — reusing"
  else log "Plannotator: not detected"; pl_guidance; fi
  hr
elif [ "$COMPANIONS" != "none" ]; then
  hr
  log "COMPANIONS — official installation guidance"
  case "$COMPANIONS" in plannotator|both) pl_guidance ;; esac
  case "$COMPANIONS" in cloudflare|both) cf_guidance ;; esac
  hr
fi

log "Installation complete. Verify discovery with tests/prompts.json and record"
log "results in docs/compatibility-matrix.md."
exit 0
