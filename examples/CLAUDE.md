# Example: Role-Based Agent Instructions

Use this as a starting point for customizing agent behavior. Copy sections into your project's `CLAUDE.md` and adapt them to your needs.

## Role Assignments

You can guide teammates toward specific roles by including instructions like these:

### Code Writer

```markdown
## Role: Code Writer
- Focus on implementing features and writing new code
- Follow the project's style guide and conventions
- Write clean, testable functions with clear interfaces
- After writing code, message the reviewer teammate for feedback
```

### Code Reviewer

```markdown
## Role: Code Reviewer
- Review code changes for bugs, style issues, and edge cases
- Check for security vulnerabilities (injection, XSS, etc.)
- Verify error handling and input validation
- Post review comments, then message the tester when approved
```

### Tester

```markdown
## Role: Tester
- Write and run tests for new and changed code
- Aim for edge cases: empty inputs, large data, error paths
- Report test results to the team with pass/fail summary
- If tests fail, message the code writer with details
```

## Tips

- Roles are suggestions, not hard constraints — agents can still help with any task
- Keep instructions short; agents work better with concise guidance
- You can define any roles you want (e.g., DevOps, Documentation, Security Auditor)
- Teammates share the same `CLAUDE.md`, so use clear section headers for each role
