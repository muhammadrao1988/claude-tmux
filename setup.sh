#!/usr/bin/env bash
set -euo pipefail

# Resolve project root (where this script lives)
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
SETTINGS_DIR="$PROJECT_DIR/.claude"
SETTINGS_FILE="$SETTINGS_DIR/settings.json"

# Check for tmux
if ! command -v tmux &>/dev/null; then
  echo "Error: tmux is not installed."
  echo ""
  echo "Install it with:"
  echo "  Ubuntu/Debian: sudo apt install tmux"
  echo "  macOS:         brew install tmux"
  echo "  Fedora:        sudo dnf install tmux"
  exit 1
fi

# Check for claude CLI
if ! command -v claude &>/dev/null; then
  echo "Error: Claude Code CLI is not installed."
  echo ""
  echo "Install it with:"
  echo "  npm install -g @anthropic-ai/claude-code"
  echo ""
  echo "Then run: claude login"
  exit 1
fi

# Create project-level .claude directory
mkdir -p "$SETTINGS_DIR"

# Create or update project-level settings.json
if [ -f "$SETTINGS_FILE" ]; then
  tmp=$(mktemp)
  python3 - "$SETTINGS_FILE" "$tmp" <<'PYEOF'
import json, sys

settings_path, tmp_path = sys.argv[1], sys.argv[2]

with open(settings_path) as f:
    settings = json.load(f)

env = settings.get("env", {})
env["CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS"] = "1"
settings["env"] = env

with open(tmp_path, "w") as f:
    json.dump(settings, f, indent=2)
    f.write("\n")
PYEOF
  mv "$tmp" "$SETTINGS_FILE"
  echo "Updated $SETTINGS_FILE"
else
  cat > "$SETTINGS_FILE" <<'EOF'
{
  "env": {
    "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1"
  }
}
EOF
  echo "Created $SETTINGS_FILE"
fi

echo ""
echo "Agent Teams enabled for this project!"
echo ""
echo "Next steps:"
echo "  1. cd $PROJECT_DIR"
echo "  2. Start tmux:  tmux new -s team"
echo "  3. Run:         claude"
echo "  4. Tell Claude to create a team, e.g.:"
echo '     "Create a team: one agent on implementation, one on tests, one on review"'
echo ""
echo "  Claude will split your tmux window into panes automatically."
