#!/usr/bin/env bash
# ANS PeakFirst (ANS 探顶法 V3.2) — Safe Cross-Platform Skill Installer
# Supports local clone OR zero-clone pipe:
#   curl -fsSL https://raw.githubusercontent.com/1008611-creater/ans-tandingfa/main/install.sh | bash -s -- --all

set -euo pipefail

SKILL_NAME="ans-peakfirst"
RAW_SKILL_URL="https://raw.githubusercontent.com/1008611-creater/ans-tandingfa/main/skills/${SKILL_NAME}/SKILL.md"
SCRIPT_PATH="${BASH_SOURCE[0]:-}"
SCRIPT_DIR=""
if [[ -n "$SCRIPT_PATH" && -f "$SCRIPT_PATH" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "$SCRIPT_PATH")" && pwd)"
fi
SOURCE_DIR="${SCRIPT_DIR:+${SCRIPT_DIR}/skills/${SKILL_NAME}}"
TMP_REMOTE=""
REMOTE_MODE=0

cleanup() {
  if [[ -n "$TMP_REMOTE" && -d "$TMP_REMOTE" ]]; then
    rm -rf "$TMP_REMOTE"
  fi
}
trap cleanup EXIT

DO_CLAUDE=0
DO_ANTIGRAVITY=0
DO_CODEX=0
DO_AGENTS=0
DO_CURSOR=0
AUTO_ALL=0
FORCE_ALL=0
DRY_RUN=0
USE_LINK=0
UNINSTALL=0

usage() {
  cat <<'EOF'
ANS PeakFirst (ANS 探顶法 V3.2) Skill Installer

Usage:
  ./install.sh [TARGETS...] [OPTIONS]
  curl -fsSL https://raw.githubusercontent.com/1008611-creater/ans-tandingfa/main/install.sh | bash -s -- --all

Targets:
  --all            Auto-detect installed tools under $HOME and install only to those
  --force-all      Install to all 5 tool directories unconditionally
  --claude         $HOME/.claude/skills/ans-peakfirst
  --antigravity    $HOME/.gemini/config/skills/ans-peakfirst
  --codex          $HOME/.codex/skills/ans-peakfirst
  --agents         $HOME/.agents/skills/ans-peakfirst (Codex / Agent Skills standard)
  --cursor         $HOME/.cursor/skills/ans-peakfirst

Options:
  --copy           Copy files (default — safe even if you later delete this cloned folder)
  --link           Create symlinks instead of copying (local clone only)
  --dry-run        Preview actions without modifying the filesystem
  --uninstall      Remove installed skill from selected/detected targets
  -h, --help       Show this help message
EOF
}

if [[ $# -eq 0 ]]; then
  if [[ ! -t 0 && -z "$SCRIPT_DIR" ]]; then
    AUTO_ALL=1
  else
    usage
    exit 0
  fi
fi

while [[ $# -gt 0 ]]; do
  case "$1" in
    --claude)      DO_CLAUDE=1 ;;
    --antigravity) DO_ANTIGRAVITY=1 ;;
    --codex)       DO_CODEX=1 ;;
    --agents)      DO_AGENTS=1 ;;
    --cursor)      DO_CURSOR=1 ;;
    --all)         AUTO_ALL=1 ;;
    --force-all)   FORCE_ALL=1 ;;
    --copy)        USE_LINK=0 ;;
    --link)        USE_LINK=1 ;;
    --dry-run)     DRY_RUN=1 ;;
    --uninstall)   UNINSTALL=1 ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option '$1'" >&2
      echo "Run './install.sh --help' for usage." >&2
      exit 1
      ;;
  esac
  shift
done

if [[ $FORCE_ALL -eq 1 ]]; then
  DO_CLAUDE=1
  DO_ANTIGRAVITY=1
  DO_CODEX=1
  DO_AGENTS=1
  DO_CURSOR=1
elif [[ $AUTO_ALL -eq 1 ]]; then
  [[ -d "${HOME}/.claude" ]] && DO_CLAUDE=1
  [[ -d "${HOME}/.gemini" ]] && DO_ANTIGRAVITY=1
  [[ -d "${HOME}/.codex"  ]] && DO_CODEX=1
  [[ -d "${HOME}/.agents" ]] && DO_AGENTS=1
  [[ -d "${HOME}/.cursor" ]] && DO_CURSOR=1
fi

if [[ $DO_CLAUDE -eq 0 && $DO_ANTIGRAVITY -eq 0 && $DO_CODEX -eq 0 && $DO_AGENTS -eq 0 && $DO_CURSOR -eq 0 ]]; then
  if [[ $AUTO_ALL -eq 1 ]]; then
    echo "No existing agent config folders detected under ${HOME} (.claude, .gemini, .codex, .agents, .cursor)."
    echo "No dot-folders were created. Specify a tool flag explicitly (e.g. --claude --agents)"
    echo "or pass --force-all to create all 5 skill directories."
    exit 0
  fi
  echo "Error: Select at least one target (--all, --force-all, --claude, --antigravity, --codex, --agents, or --cursor)." >&2
  exit 1
fi

if [[ $UNINSTALL -eq 0 ]]; then
  if [[ -z "$SOURCE_DIR" || ! -f "${SOURCE_DIR}/SKILL.md" ]]; then
    REMOTE_MODE=1
    if [[ $USE_LINK -eq 1 ]]; then
      echo "Note: --link requires a local git clone; switching to standalone --copy mode." >&2
      USE_LINK=0
    fi
    if [[ $DRY_RUN -eq 0 ]]; then
      command -v curl >/dev/null 2>&1 || { echo "Error: curl is required for remote install." >&2; exit 1; }
      TMP_REMOTE="$(mktemp -d)"
      SOURCE_DIR="${TMP_REMOTE}/${SKILL_NAME}"
      mkdir -p "$SOURCE_DIR"
      curl -fsSL "$RAW_SKILL_URL" -o "${SOURCE_DIR}/SKILL.md"
    else
      SOURCE_DIR="<remote:${RAW_SKILL_URL}>"
    fi
  fi
fi

remove_dest_safely() {
  local label="$1"
  local dest="$2"
  local mode="$3"

  # Symlink: unlink ONLY the link itself, never recurse into target repo
  if [[ -L "$dest" ]]; then
    rm -f "$dest"
    return 0
  fi

  if [[ -d "$dest" ]]; then
    if [[ -f "${dest}/SKILL.md" ]]; then
      rm -rf "$dest"
      return 0
    fi
    if [[ "$mode" == "uninstall" ]]; then
      echo "[skip]    ${label}: ${dest} does not look like an ans-peakfirst install; left untouched"
      return 1
    fi
    local backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    echo "[backup]  ${label}: moved existing directory to ${backup}"
    return 0
  fi

  if [[ -e "$dest" ]]; then
    if [[ "$mode" == "uninstall" ]]; then
      echo "[skip]    ${label}: ${dest} is an unrelated file; left untouched"
      return 1
    fi
    local backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    echo "[backup]  ${label}: moved existing file to ${backup}"
    return 0
  fi
  return 0
}

install_target() {
  local label="$1"
  local parent_dir="$2"
  local dest="${parent_dir}/${SKILL_NAME}"

  if [[ $UNINSTALL -eq 1 ]]; then
    if [[ -L "$dest" || -e "$dest" ]]; then
      if [[ $DRY_RUN -eq 1 ]]; then
        if [[ -L "$dest" ]]; then
          echo "[dry-run] Would unlink ${label}: ${dest}"
        else
          echo "[dry-run] Would remove ${label}: ${dest}"
        fi
      else
        if remove_dest_safely "$label" "$dest" "uninstall"; then
          echo "[removed] ${label}: ${dest}"
        fi
      fi
    else
      echo "[skip]    ${label}: not installed (${dest})"
    fi
    return 0
  fi

  if [[ $DRY_RUN -eq 1 ]]; then
    if [[ $USE_LINK -eq 1 ]]; then
      echo "[dry-run] Would symlink ${dest} -> ${SOURCE_DIR} (${label})"
    else
      echo "[dry-run] Would copy ${SOURCE_DIR} -> ${dest} (${label})"
    fi
    return 0
  fi

  mkdir -p "$parent_dir"
  remove_dest_safely "$label" "$dest" "replace"

  if [[ $USE_LINK -eq 1 ]]; then
    ln -s "$SOURCE_DIR" "$dest"
    echo "[linked]  ${label}: ${dest} -> ${SOURCE_DIR}"
  else
    cp -R "$SOURCE_DIR" "$dest"
    echo "[copied]  ${label}: ${dest}"
  fi
}

[[ $DO_CLAUDE -eq 1 ]]      && install_target "Claude Code"  "${HOME}/.claude/skills"
[[ $DO_ANTIGRAVITY -eq 1 ]] && install_target "Antigravity"  "${HOME}/.gemini/config/skills"
[[ $DO_CODEX -eq 1 ]]       && install_target "Codex CLI"    "${HOME}/.codex/skills"
[[ $DO_AGENTS -eq 1 ]]      && install_target "Agent Skills" "${HOME}/.agents/skills"
[[ $DO_CURSOR -eq 1 ]]      && install_target "Cursor"       "${HOME}/.cursor/skills"

echo ""
if [[ $DRY_RUN -eq 1 ]]; then
  echo "Dry run complete. No files were changed."
elif [[ $UNINSTALL -eq 1 ]]; then
  echo "Uninstall complete."
else
  if [[ $USE_LINK -eq 1 ]]; then
    echo "Warning: Installed via symlinks — keep ${SCRIPT_DIR} in place (or re-run without --link for a standalone copy)."
  fi
  echo "Done! Open a fresh agent session and trigger with:"
  echo "  • Chinese: 「下一步最优」"
  echo "  • English: \"PeakFirst\" or \"Next best move\""
  if [[ $REMOTE_MODE -eq 0 ]]; then
    echo "Optional: copy examples/taste-log.example.md (or .en.md) to ./taste-log.md in your project root."
  fi
fi
