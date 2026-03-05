# Claude Code Agent Teams with tmux
plug-and-play `.claude` folder for running parallel agents in tmux

![Agent Teams](https://img.shields.io/badge/Agent_Teams-tmux-64ffda?style=flat&labelColor=1a1a2e) ![Plug & Play](https://img.shields.io/badge/Plug_&_Play-.claude_folder-e8486a?style=flat&labelColor=1a1a2e) ![License](https://img.shields.io/badge/License-MIT-bd93f9?style=flat&labelColor=1a1a2e)

<p align="center">
  <img src="assets/tmux-split.svg" alt="Agent Teams in tmux split panes" width="700">
</p>

---

## CONCEPTS

Before diving in, here's how the pieces fit together:

| Concept | What it is | How it's created |
|---------|-----------|-----------------|
| **Agent** | A single Claude Code session running in your terminal | You run `claude` |
| **Subagent** | A specialized agent with its own prompt, tools, and model — acts as a tool other agents can invoke | Defined as `.md` files in `.claude/agents/` |
| **Custom Agent** | A subagent you create yourself for your project's specific needs | You create a `.md` file in `.claude/agents/` |
| **Agent Team** | Multiple agents (a lead + teammates) working in parallel on the same codebase with shared task list and mailbox | You ask Claude to "create a team" |
| **tmux** | Terminal multiplexer — splits your terminal into panes so you can see all agents at once | Each teammate gets its own pane |

**How they connect:**

```
You → claude (Agent) → "Create a team"
                            │
                    ┌───────┼───────┐
                    ▼       ▼       ▼
               Teammate  Teammate  Teammate    ← Agent Team (in tmux panes)
                    │       │       │
                    ▼       ▼       ▼
               implementer  tester  code-reviewer  ← Subagents (tools they invoke)
                    │       │       │
                    └───────┼───────┘
                            ▼
                  Shared: task list, mailbox,
                  codebase, CLAUDE.md
```

> **Key distinction:** Teammates are created on the fly by the team lead based on your prompt. Subagents are pre-defined tools in `.claude/agents/` that any agent (lead or teammate) can invoke for specialized work.

---

## WHAT'S INSIDE

```
.claude/
├── settings.json                 # Enables agent teams
└── agents/
    ├── implementer.md            # Subagent: writes production code
    ├── code-reviewer.md          # Subagent: reviews for bugs & security
    └── tester.md                 # Subagent: writes and runs tests
CLAUDE.md                         # Shared rules all agents follow
setup.sh                          # One-click enable
```

<p align="center">
  <img src="assets/architecture.svg" alt="Architecture: Team Lead → Agents → Shared Layer" width="700">
</p>

---

## SETUP

**Option A** — Clone and use directly:
```bash
git clone https://github.com/muhammadrao1988/claude-tmux.git
cd claude-tmux
bash setup.sh
```

**Option B** — Copy into an existing project:
```bash
cp -r claude-tmux/.claude /path/to/your/project/
cp claude-tmux/CLAUDE.md /path/to/your/project/
```

> `setup.sh` creates `.claude/settings.json` with `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` at the **project level** — your global `~/.claude/settings.json` stays untouched.

---

## USAGE

```bash
cd your-project
tmux new -s team
claude
```

Then tell Claude to create a team. For example:

```
Create a team to build a REST API with authentication.
```

or simply:

```
Create a team and work on the open issues in this repo.
```

Claude reads `CLAUDE.md` for team rules, knows about subagents in `.claude/agents/`, creates the team, splits tmux into panes, and starts coordinating.

---

## NAVIGATING TMUX

| Action | Keys |
|--------|------|
| Switch pane | `Ctrl+B` → arrow key |
| Cycle teammates | `Shift+Down` |
| Toggle task list | `Ctrl+T` |
| Message a teammate | `Shift+Down` to them, then type |
| Detach (agents keep running) | `Ctrl+B` → `d` |
| Reattach | `tmux attach -t team` |

> **Display mode** defaults to `"auto"` — split panes inside tmux, in-process otherwise. Override with `claude --teammate-mode in-process` or `claude --teammate-mode tmux`.

---

## CUSTOM AGENTS (SUBAGENTS)

This repo ships with 3 subagents. Add your own by creating a `.md` file in `.claude/agents/`:

```markdown
---
name: security-auditor
description: Audits code for security vulnerabilities
tools: Read, Grep, Glob, Bash
model: sonnet
---

You are a security auditor. Review code for OWASP top 10
vulnerabilities. Reference specific lines and suggest fixes.
```

### Included Subagents

| Agent | File | Description | Model |
|-------|------|-------------|-------|
| implementer | [`.claude/agents/implementer.md`](.claude/agents/implementer.md) | Writes production code | sonnet |
| code-reviewer | [`.claude/agents/code-reviewer.md`](.claude/agents/code-reviewer.md) | Reviews for bugs & security | sonnet |
| tester | [`.claude/agents/tester.md`](.claude/agents/tester.md) | Writes and runs tests | sonnet |

### Configuration

| Field | Required | Options |
|-------|----------|---------|
| `name` | Yes | Any unique name |
| `description` | Yes | When this agent should be invoked |
| `prompt` | Yes | The markdown body below the frontmatter |
| `tools` | No | `Read`, `Edit`, `Write`, `Bash`, `Glob`, `Grep`, etc. |
| `model` | No | `opus`, `sonnet`, `haiku`, or `inherit` |
| `maxTurns` | No | Max agentic turns before stopping |

### Scope

| Location | Scope |
|----------|-------|
| `.claude/agents/` | Project-level — shared with your team via git |
| `~/.claude/agents/` | Global — available in all your projects |

---

## CLEANUP

```bash
tmux kill-session -t team      # kill one session
tmux kill-server               # kill all sessions
```

> Active teammates consume tokens even when idle — always clean up when done.

---

## TROUBLESHOOTING

| Problem | Fix |
|---------|-----|
| `tmux: command not found` | `sudo apt install tmux` or `brew install tmux` |
| Teams not starting | Run `bash setup.sh` — needs `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` |
| No split panes | Start Claude **inside** a tmux session |
| Custom agents not loading | Restart Claude or run `/agents` to reload |
| Orphaned sessions | `tmux ls` → kill stale ones |
| High token usage | Keep teams small, use focused prompts, clean up when done |

---

## REFERENCES

- [Agent Teams docs](https://code.claude.com/docs/en/agent-teams)
- [Custom Subagents docs](https://code.claude.com/docs/en/sub-agents)
- [Settings docs](https://code.claude.com/docs/en/settings)
- [tmux wiki](https://github.com/tmux/tmux/wiki)

## LICENSE

[MIT](LICENSE)
