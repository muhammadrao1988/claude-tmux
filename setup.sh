#!/usr/bin/env bash
set -euo pipefail

SETTINGS_FILE="$HOME/.claude/settings.json"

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

# Ensure ~/.claude directory exists
mkdir -p "$HOME/.claude"

# Create or update settings.json
if [ -f "$SETTINGS_FILE" ]; then
  # File exists — merge in our settings using a temp file
  tmp=$(mktemp)
  python3 - "$SETTINGS_FILE" "$tmp" <<'PYEOF'
import json, sys

settings_path, tmp_path = sys.argv[1], sys.argv[2]

with open(settings_path) as f:
    settings = json.load(f)

env = settings.get("env", {})
env["CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS"] = "1"
settings["env"] = env
settings["teammateMode"] = "tmux"

with open(tmp_path, "w") as f:
    json.dump(settings, f, indent=2)
    f.write("\n")
PYEOF
  mv "$tmp" "$SETTINGS_FILE"
  echo "Updated $SETTINGS_FILE"
else
  # Create new settings file
  cat > "$SETTINGS_FILE" <<'EOF'
{
  "env": {
    "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1"
  },
  "teammateMode": "tmux"
}
EOF
  echo "Created $SETTINGS_FILE"
fi

echo ""
echo "Agent Teams with tmux is now enabled!"
echo ""
echo "Next steps:"
echo "  1. Open a terminal and run: claude"
echo "  2. Ask Claude to create teammates, e.g.:"
echo '     "Create 3 teammates: a code writer, a reviewer, and a tester"'
echo ""
echo "  Claude will automatically split your tmux window into panes."
