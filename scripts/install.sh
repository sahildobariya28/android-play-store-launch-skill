#!/usr/bin/env bash
# Install the android-play-store-launch skill into your coding agents.
#
# One command:
#   curl -fsSL https://raw.githubusercontent.com/sahildobariya28/android-play-store-launch-skill/main/scripts/install.sh | bash
#
# Options:
#   --agent claude|codex|cursor|all   Which agent(s) to install for (default: all)
#   --project                         Install into the current project instead of your home directory
#
# Examples:
#   curl -fsSL .../install.sh | bash -s -- --agent claude
#   curl -fsSL .../install.sh | bash -s -- --project
#
# What it does: downloads this repository's tarball from GitHub and copies
# skills/android-play-store-launch/ into the skill folders your agents read:
#   ~/.agents/skills/   (Codex, Cursor, Gemini CLI, Copilot, and others)
#   ~/.claude/skills/   (Claude Code)
# No sudo, nothing outside your home directory (or project, with --project).
# Re-running updates the skill in place.

set -euo pipefail

REPO="sahildobariya28/android-play-store-launch-skill"
SKILL="android-play-store-launch"
AGENT="all"
PROJECT=0

while [ $# -gt 0 ]; do
  case "$1" in
    --agent)
      AGENT="${2:-all}"; shift 2 ;;
    --agent=*)
      AGENT="${1#--agent=}"; shift ;;
    --project)
      PROJECT=1; shift ;;
    -h|--help)
      sed -n '2,20p' "$0" 2>/dev/null || true; exit 0 ;;
    *)
      echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

case "$AGENT" in
  all|claude|claude-code|codex|cursor) ;;
  *) echo "Unknown agent: $AGENT (use claude, codex, cursor, or all)" >&2; exit 1 ;;
esac

if [ "$PROJECT" -eq 1 ]; then
  BASE="."
else
  BASE="$HOME"
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

URL="https://codeload.github.com/${REPO}/tar.gz/refs/heads/main"
echo "Downloading ${SKILL} from github.com/${REPO} ..."
if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$URL" -o "$TMP/repo.tar.gz"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$TMP/repo.tar.gz" "$URL"
else
  echo "Error: curl or wget is required." >&2; exit 1
fi

tar -xzf "$TMP/repo.tar.gz" -C "$TMP"
SRC="$(find "$TMP" -type d -path "*/skills/${SKILL}" | head -n 1)"
if [ -z "$SRC" ] || [ ! -f "$SRC/SKILL.md" ]; then
  echo "Error: skill folder not found in the downloaded archive." >&2; exit 1
fi

install_to() {
  dest="$1"
  mkdir -p "$(dirname "$dest")"
  rm -rf "$dest"
  cp -R "$SRC" "$dest"
  echo "  ✓ $dest"
}

echo "Installing for: $AGENT"
case "$AGENT" in
  all)
    install_to "$BASE/.agents/skills/$SKILL"
    install_to "$BASE/.claude/skills/$SKILL"
    ;;
  claude|claude-code)
    install_to "$BASE/.claude/skills/$SKILL"
    ;;
  codex|cursor)
    install_to "$BASE/.agents/skills/$SKILL"
    ;;
esac

echo ""
echo "Done. Restart your coding agent (or start a new session) and ask it to"
echo "audit your app for Play Store readiness — the skill loads automatically."
