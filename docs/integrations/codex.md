# Codex integration

Use the portable instructions with Codex repository guidance and supported skills/MCP capabilities. Feature availability and subagent support can differ by product surface and release.

1. Put project-wide guidance in root `AGENTS.md`.
2. Keep specialist prompts in `agents/` and invoke/adapt them as task-specific instructions where supported.
3. Place reusable playbooks in the host's supported skill format if enabled.
4. Use project records as shared durable context.
5. Verify the installed Codex surface supports the delegation pattern; otherwise run the specialist checklist sequentially.

Do not assume an OpenCode plugin or config file can be loaded by Codex unchanged.