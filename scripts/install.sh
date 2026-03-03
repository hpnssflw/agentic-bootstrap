#!/usr/bin/env bash
# Agentic Bootstrap Installer
# Installs /bootstrap-project and /task skills to ~/.claude/skills/
# Works on Mac, Linux, and Windows (Git Bash)

set -e

REPO_URL="https://raw.githubusercontent.com/hpnssflw/agentic-bootstrap/main"
SKILL_DIR="$HOME/.claude/skills"

echo ""
echo "Agentic Bootstrap Installer"
echo "==========================="
echo ""

# Detect OS
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" || "$OSTYPE" == "win32" ]]; then
  SKILL_DIR="/c/Users/$USERNAME/.claude/skills"
  echo "Detected: Windows (Git Bash)"
else
  echo "Detected: Unix"
fi

echo "Installing to: $SKILL_DIR"
echo ""

# Create skill directories
mkdir -p "$SKILL_DIR/bootstrap-project"
mkdir -p "$SKILL_DIR/task"

# Download bootstrap-project skill
echo "Downloading /bootstrap-project skill..."
curl -fsSL "$REPO_URL/.claude/skills/bootstrap-project/SKILL.md" \
  -o "$SKILL_DIR/bootstrap-project/SKILL.md"
echo "  OK: /bootstrap-project"

# Download task skill
echo "Downloading /task skill..."
curl -fsSL "$REPO_URL/.claude/skills/task/SKILL.md" \
  -o "$SKILL_DIR/task/SKILL.md"
echo "  OK: /task"

echo ""
echo "Installation complete!"
echo ""
echo "Available in Claude Code:"
echo "  /bootstrap-project  — scaffold a new project from a business idea"
echo "  /task               — resume current task from PROGRESS.md"
echo ""
echo "To bootstrap a new project:"
echo "  mkdir my-project && cd my-project"
echo "  claude"
echo "  /bootstrap-project"
echo ""
