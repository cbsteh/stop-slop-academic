#!/usr/bin/env bash
# install.sh: install the stop-slop-academic skill without the plugin system.
# Prefer the plugin install in README.md; use this for a plain skill folder.
# Usage: curl -sL https://raw.githubusercontent.com/cbsteh/stop-slop-academic/main/install.sh | bash

set -euo pipefail

SKILL_NAME="stop-slop-academic"
SKILLS_ROOT="${HOME}/.claude/skills"
SKILL_DIR="${SKILLS_ROOT}/${SKILL_NAME}"
OLD_DIR="${SKILLS_ROOT}/anti-ai-writing"
RAW_URL="https://raw.githubusercontent.com/cbsteh/stop-slop-academic/main/skills/${SKILL_NAME}/SKILL.md"

# Under "curl | bash", stdin is the script itself, so prompts read from the terminal.
ask() {
  local reply=""
  if [ -r /dev/tty ]; then
    read -r -p "$1 [y/N] " reply < /dev/tty || true
  fi
  case "$reply" in [yY]|[yY][eE][sS]) return 0 ;; *) return 1 ;; esac
}

echo "Installing Claude Code skill: ${SKILL_NAME}"
echo "Destination: ${SKILL_DIR}/SKILL.md"

if [ -f "${SKILL_DIR}/SKILL.md" ] && ! ask "Existing installation found. Overwrite?"; then
  echo "Aborted. Existing skill kept."
  exit 0
fi

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
curl -fsSL "${RAW_URL}" -o "$tmp"
mkdir -p "${SKILL_DIR}"
mv "$tmp" "${SKILL_DIR}/SKILL.md"
echo "Installed ${SKILL_DIR}/SKILL.md"

# The old anti-ai-writing skill covers the same requests; two overlapping skills compete.
if [ -d "${OLD_DIR}" ]; then
  echo "Found the older anti-ai-writing skill at ${OLD_DIR}."
  if ask "Remove it?"; then
    rm -rf "${OLD_DIR}"
    echo "Removed ${OLD_DIR}"
  else
    echo "Kept it. Remove it later with: rm -rf \"${OLD_DIR}\""
  fi
fi

echo "Restart Claude Code, then check with /skills."
