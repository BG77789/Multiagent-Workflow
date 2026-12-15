# Delegation protocol

## When to delegate
Delegate when at least one condition is true:
- Work spans distinct domains with meaningful specialist expertise.
- Independent research or test design can run while implementation proceeds.
- Separate modules can be implemented against stable contracts.
- Independent review is valuable due to risk or scope.

Do not delegate trivial edits, simple factual questions, or work whose dependencies are not yet understood.

## Task packet
Every delegation includes:
- Objective and expected user-visible outcome.
- Relevant project state and source files.
- In-scope and out-of-scope work.
- Named owner and files/modules they may change.
- Interfaces/contracts and dependencies.
- Acceptance criteria and required tests.
- Risks, assumptions, and stop conditions.

## Parallelism
Parallelize independent research, isolated modules, and review/test planning. Serialize architecture decisions, shared contracts, schema migrations, and integration. If multiple agents need the same files, assign one editor or use isolated worktrees with an explicit merge owner.

## Handoff
A handoff states: completed work, changed files, decisions, test commands/results, unresolved issues, and next dependency. Write durable findings to project records.

## Runtime honesty
Before delegation, check whether the host can launch subagents and whether the current model/tool permissions permit it. If unavailable, explain that execution will be sequential. Never fabricate agent identities, tool calls, or parallel work.
