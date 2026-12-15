# Architecture overview

## Roles and authority
The orchestrator coordinates the workflow and communicates with the user. The architect maintains system coherence. Specialists implement bounded domain tasks. QA and code review independently verify. The user owns product decisions and approvals.

## Layers
1. **Portable core:** Markdown instructions, contracts, skills, templates, and workflow protocols.
2. **Host adapter:** maps roles to the host's native agents, rules, commands, skills, and tools.
3. **Project state:** shared, versioned records describing current facts and decisions.
4. **Execution:** specialist work, integration, tests, QA, and review.

## Important limitation
A prompt file cannot create runtime capabilities. Parallel subagents, worktrees, tool permissions, hooks, and persistent memory depend on the host application and its configuration. An adapter must detect and document those capabilities rather than imply they exist.
