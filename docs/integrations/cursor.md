# Cursor integration

Cursor supports project rules and agentic workflows, but exact agent, rule, and command capabilities vary by version and plan.

1. Convert stable rules from `AGENTS.md` into Cursor project rules using the current documented format.
2. Keep specialist role prompts reusable in `agents/`, or map them to native subagents if your version supports them.
3. Keep `skills/` and project records in the repository.
4. Configure MCP/tool access deliberately and grant only required permissions.
5. Verify actual parallel-agent support before planning concurrent work.

The OpenCode-specific runtime is not a Cursor plugin. Use Cursor's native configuration.