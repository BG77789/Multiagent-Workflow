# Delegation protocol

## When to delegate

Delegate when distinct expertise, independent review/test design or separable module work justifies context and coordination cost. Do not spawn agents for trivial edits or duplicate investigations.

## Task packet

Include objective/outcome, task-contract ID and invariants, relevant files/decisions, named owner, allowed files, exclusions, interfaces/dependencies, artifacts, acceptance checks, tests, risk and stop conditions. Use templates/TASK_CONTRACT.md for substantial work.

## Parallelism

Parallelize independent research, isolated modules against stable contracts and independent test design. Serialize architecture decisions, shared contracts, overlapping files, migrations and integration. Assign one editor to shared files or use host-supported isolated worktrees with an integration owner.

## Verification roles

Implementer cannot self-approve. QA validates behavior. Adversarial Tester challenges the candidate in isolation. Verification Engineer checks contracts/evidence. Code Reviewer examines integrated diff. Actual independence depends on host capabilities.

## Handoff

Return result, files changed, decisions, commands/results, candidate revision, evidence, defects/risks, unresolved questions and next dependency. Keep handoffs concise and link full artifacts.

## Runtime honesty

Detect subagent/worktree capabilities. If unavailable, disclose and work sequentially. Never fabricate child sessions, parallel activity or tool results.
