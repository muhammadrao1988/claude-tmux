# Team Instructions

## Coordination

- Check the shared task list before starting work
- Claim a task before working on it — don't duplicate effort
- Post status updates after completing each task
- If blocked, message the relevant teammate via the mailbox

## Subagents

Use the project's custom subagents (`.claude/agents/`) for specialized work:

- Delegate implementation tasks to **implementer**
- Delegate code review to **code-reviewer**
- Delegate test writing and execution to **tester**

When creating a team, assign teammates tasks and have them invoke these subagents as needed.

## Standards

- Keep changes small and focused
- Write tests for new functionality
- Get a review before merging

## Handoffs

- When done, message the next teammate with context
- If waiting on someone, pick up the next unclaimed task
- If two agents need the same file, coordinate first
