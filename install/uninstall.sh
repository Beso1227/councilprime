#!/usr/bin/env bash
# Project Counsel — safe uninstaller (Linux / macOS / Git Bash / WSL)
# Removes only Project Counsel-owned files. Never deletes shared parent dirs,
# user-managed skills, or unrelated configuration. Companions are separate.
set -euo pipefail

# Re-exec under bash when launched via `sh uninstall.sh` (bashisms below).
if [ -z "${BASH_VERSION:-}" ]; then
  exec bash "$0" "$@"
fi

if [ -z "${HOME:-}" ]; then
  if [ -n "${USERPROFILE:-}" ]; then
    HOME="$USERPROFILE"
  else
    HOME="$(cd ~ 2>/dev/null && pwd || true)"
  fi
fi
[ -n "${HOME:-}" ] || { printf '[PC] ERROR: HOME is not set\n' >&2; exit 1; }
export HOME

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCOPE="local"; AGENT=""; DEST=""; PROJECT="$PWD"; YES=0
while [ $# -gt 0 ]; do
  case "$1" in
    --local) SCOPE="local"; shift ;;
    --global) SCOPE="global"; shift ;;
    --agent) [ $# -ge 2 ] || { printf '[PC] ERROR: --agent requires a value\n' >&2; exit 1; }; AGENT="$2"; shift 2 ;;
    --dest) [ $# -ge 2 ] || { printf '[PC] ERROR: --dest requires a value\n' >&2; exit 1; }; DEST="$2"; shift 2 ;;
    --project) [ $# -ge 2 ] || { printf '[PC] ERROR: --project requires a value\n' >&2; exit 1; }; PROJECT="$2"; shift 2 ;;
    --yes) YES=1; shift ;;
    *) shift ;;
  esac
done
if [ -n "$DEST" ]; then
  case "$DEST" in
    "~/"*) DEST="$HOME/${DEST#\~/}" ;;
  esac
  case "$DEST" in
    /*|[A-Za-z]:[\\/]*) ;;
    *) DEST="$PWD/$DEST" ;;
  esac
  while [ "${DEST%/}" != "$DEST" ] && [ "$DEST" != "/" ]; do DEST="${DEST%/}"; done
fi

log(){ printf '[PC] %s\n' "$*"; }
err(){ printf '[PC] ERROR: %s\n' "$*" >&2; }

AGENTS=(
  "opencode|$HOME/.config/opencode/skills"
  "codex|$HOME/.codex/skills"
  "claude-code|$HOME/.claude/skills"
  "cursor|$HOME/.cursor/rules"
  "windsurf|$HOME/.windsurf/rules"
  "gemini-cli|$HOME/.gemini/skills"
  "github-copilot|$HOME/.config/github-copilot/skills"
  "cline|$HOME/.cline/rules"
  "roo-code|$HOME/.roo/rules"
)

is_catalog_agent(){ for row in "${AGENTS[@]}"; do [ "${row%%|*}" = "$1" ] && return 0; done; return 1; }

dest_for(){
  local id="$1" base="$2"
  if [ "$SCOPE" = "global" ]; then printf '%s/project-counsel' "$base"; return; fi
  case "$id" in
    opencode) printf '%s/.opencode/skills/project-counsel' "$PROJECT" ;;
    codex) printf '%s/.codex/skills/project-counsel' "$PROJECT" ;;
    claude-code) printf '%s/.claude/skills/project-counsel' "$PROJECT" ;;
    cursor) printf '%s/.cursor/rules/project-counsel' "$PROJECT" ;;
    windsurf) printf '%s/.windsurf/rules/project-counsel' "$PROJECT" ;;
    gemini-cli) printf '%s/.gemini/skills/project-counsel' "$PROJECT" ;;
    github-copilot) printf '%s/.github/skills/project-counsel' "$PROJECT" ;;
    cline) printf '%s/.cline/rules/project-counsel' "$PROJECT" ;;
    roo-code) printf '%s/.roo/rules/project-counsel' "$PROJECT" ;;
    *) printf '%s/.agents/%s/project-counsel' "$PROJECT" "$id" ;;
  esac
}

log "PROJECT COUNSEL — UNINSTALL"
targets=()
add_target() {
  local d="$1" existing
  [ -e "$d" ] || return 0
  for existing in ${targets[@]+"${targets[@]}"}; do [ "$existing" = "$d" ] && return 0; done
  targets+=("$d")
}
is_project_counsel_dir() {
  local d="$1"
  [ -f "$d/SKILL.md" ] && grep -q '^name:[[:space:]]*project-counsel' "$d/SKILL.md" 2>/dev/null
}
if [ -n "$DEST" ]; then
  add_target "$DEST"
else
  for row in "${AGENTS[@]}"; do
    id="${row%%|*}"; base="${row#*|}"
    if [ -n "$AGENT" ] && [ "$AGENT" != "$id" ]; then continue; fi
    add_target "$(dest_for "$id" "$base")"
  done

  # Generic fallback ids (including any unlisted CLI agent).
  if [ -n "$AGENT" ] && ! is_catalog_agent "$AGENT" && [[ "$AGENT" =~ ^[a-z0-9][a-z0-9._-]*$ ]]; then
    if [ "$SCOPE" = "global" ]; then
      add_target "$HOME/.config/$AGENT/skills/project-counsel"
    else
      add_target "$PROJECT/.agents/$AGENT/project-counsel"
    fi
  fi

  # Any agent installed via the generic fallback (extra or custom ids).
  if [ -z "$AGENT" ]; then
    if [ "$SCOPE" != "local" ]; then
      shopt -s nullglob
      for d in "$HOME"/.config/*/skills/project-counsel; do add_target "$d"; done
      shopt -u nullglob
    fi
    if [ "$SCOPE" != "global" ]; then
      shopt -s nullglob
      for d in "$PROJECT"/.agents/*/project-counsel; do add_target "$d"; done
      shopt -u nullglob
    fi
  fi
fi

if [ ${#targets[@]} -eq 0 ]; then log "No Project Counsel installation found."; exit 0; fi

log "Will remove (Project Counsel-owned only):"
for d in "${targets[@]}"; do log "  - $d"; done
if [ "$YES" -ne 1 ]; then
  read -r -p "Remove these directories? [y/N] " ans
  case "$ans" in y|Y|yes|YES) ;; *) log "Cancelled."; exit 0 ;; esac
fi

for d in "${targets[@]}"; do
  # Only remove if it looks like our install (SKILL.md with our frontmatter).
  if is_project_counsel_dir "$d"; then
    rm -rf "$d" && log "Removed: $d"
    case "$d" in
      */.codex/skills/project-counsel)
        adir="$(dirname "$(dirname "$d")")/agents"
        marker="$adir/.pc-managed-openai-yaml"
        if [ -f "$marker" ]; then
          rm -f "$adir/openai.yaml" "$marker"
          log "Removed managed config: $adir/openai.yaml"
        fi ;;
    esac
  else err "Refusing to remove unrecognized directory: $d"; fi
done

log "Companions are managed separately (Plannotator, Cloudflare Security Audit)."
log "Uninstall complete."
exit 0
