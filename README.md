# Claude Code Agent Teams with tmux

Run multiple Claude Code agents side by side in tmux panes — a code writer, reviewer, and tester working together on your project.

## What are Claude Code Agent Teams?

Agent Teams let you run multiple Claude Code instances that collaborate in real time. Each agent gets its own tmux pane, can see the shared codebase, and can message other agents directly. You orchestrate them from a single terminal.

## Prerequisites

- [tmux](https://github.com/tmux/tmux) installed
- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed (`npm install -g @anthropic-ai/claude-code`)
- Logged in (`claude login`)

## Quick Setup

```bash
git clone https://github.com/YOUR_USERNAME/claude-tmux.git
cd claude-tmux
bash setup.sh
```

The setup script:
1. Verifies tmux and claude are installed
2. Enables agent teams in `~/.claude/settings.json`

## Launch Your First Team

1. Start a tmux session:
   ```bash
   tmux new -s team
   ```

2. Launch Claude Code:
   ```bash
   claude
   ```

3. Ask Claude to create teammates:
   ```
   Create 3 teammates: a code writer, a reviewer, and a tester.
   The writer should implement a fizzbuzz function,
   the reviewer should check it, and the tester should write tests.
   ```

Claude will automatically split your tmux window into panes — one per agent.

## How It Works

```
┌─────────────────────────────────────────┐
│ tmux session: "team"                    │
├──────────────┬──────────┬───────────────┤
│  You +       │ Reviewer │    Tester     │
│  Code Writer │          │               │
│              │ Reviews  │ Writes and    │
│  Writes code │ changes, │ runs tests,   │
│  and sends   │ posts    │ reports       │
│  to reviewer │ feedback │ results       │
├──────────────┴──────────┴───────────────┤
│  Shared: codebase, CLAUDE.md, task list │
└─────────────────────────────────────────┘
```

- **Shared codebase** — all agents read/write the same files
- **CLAUDE.md** — every agent loads `CLAUDE.md` for shared instructions
- **Direct messaging** — agents can send messages to specific teammates
- **Task list** — agents coordinate via a shared task list

## Navigating tmux Panes

| Action | Command |
|--------|---------|
| Click a pane | Mouse click (if mouse mode enabled) |
| Switch pane | `Ctrl+B` then arrow key |
| Cycle agents in a pane | `Shift+Down` |
| List sessions | `tmux ls` |
| Detach from session | `Ctrl+B` then `d` |
| Reattach | `tmux attach -t team` |

## Customizing Agent Roles with CLAUDE.md

Edit `CLAUDE.md` in your project root to give all agents shared instructions. See [`examples/CLAUDE.md`](examples/CLAUDE.md) for role-based templates like:

- **Code Writer** — implements features, follows style guide
- **Code Reviewer** — checks for bugs and security issues
- **Tester** — writes and runs tests, reports results

## Cleanup

List active tmux sessions:
```bash
tmux ls
```

Kill a specific session:
```bash
tmux kill-session -t team
```

Kill all tmux sessions:
```bash
tmux kill-server
```

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `tmux: command not found` | Install tmux (see [Prerequisites](#prerequisites)) |
| Teams not starting | Run `bash setup.sh` to enable the feature flag |
| Orphaned sessions | Run `tmux ls` and kill stale sessions |
| Agents not communicating | Ensure all agents are in the same tmux session |
| Settings not applied | Check `~/.claude/settings.json` has `teammateMode: "tmux"` |

## License

[MIT](LICENSE)
