# Generic coding-agent integration

For an IDE or agent runtime without a dedicated adapter:

1. Add `AGENTS.md` or its equivalent as repository instructions.
2. Keep specialist role prompts in `agents/`.
3. Use one orchestrator task following `delegation-protocol.md`.
4. If parallel agents exist, assign isolated scopes and shared contracts. Otherwise run roles sequentially.
5. Store decisions, handoffs, and status in project records.
6. Apply quality gates before declaring completion.

The portable core is plain Markdown. Runtime-specific tools, permissions, memory, and parallel execution still need host-specific setup.