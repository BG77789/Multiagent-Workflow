# Claude Code integration

Use the portable role definitions as source material for Claude Code's native project instructions, subagents, skills, and hooks. Follow current official Claude Code documentation for supported frontmatter, tool permissions, and file locations.

## Suggested setup
1. Place project-wide rules from `AGENTS.md` into `CLAUDE.md` (or reference the file if your workflow supports it).
2. Convert each specialist role into a native subagent definition under the currently supported project subagent directory.
3. Convert relevant playbooks from `skills/` into native skills using the current required directory and metadata format.
4. Keep templates and shared records in the repository.
5. Restrict subagent tools and filesystem access to the task's scope.
6. Validate a small delegated task and confirm subagent execution in the host's trace/output.

Do not copy OpenCode plugin code into Claude Code; host adapters are not interchangeable.
