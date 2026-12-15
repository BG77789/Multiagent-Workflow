# Architecture overview

## Design objective

A host-independent, verification-first engineering workflow that uses specialist agents for uncertain reasoning and deterministic tools for repeatable checks. A coding agent proposes a change; the task contract defines correctness; independent verification determines whether required evidence is sufficient.

## Layers

1. Portable instruction core: shared agent contract, specialist roles, task protocol, templates and policies.
2. Host adapter: maps roles to native agents, permissions, skills, hooks and tools actually supported by the host.
3. Project specification: task contracts, architecture, interfaces, invariants, decisions and constraints.
4. Implementation: bounded specialist changes against stable contracts.
5. Deterministic verification: schema/type/build/static/test checks.
6. Adversarial verification: seeded property tests, fuzzing, mutations in disposable copies, state-machine tests and controlled fault injection.
7. Independent review: QA, blind investigation, code review and evidence evaluation.
8. Evidence registry: verification certificates, defect reports, regression tests and project quality records.

## MCA and AURA

- MCA defines what must remain true and what evidence is required.
- AURA actively searches for counterexamples and weaknesses in the tests.
- Token-efficiency policy keeps context and model calls bounded without skipping required checks.
- Verification certificates store scoped evidence tied to exact revisions.

These are workflow architecture concepts. The repository's OpenCode bridge is currently a project-memory adapter, not an implementation of the verifier, test runner or proof engine.

## Trust boundaries

The implementer is not the sole judge of its own output. QA and review inspect actual artifacts and behavior. Evidence identifies tool, version, configuration, target revision and scope. Model-generated explanations are not proof artifacts.

## Host capability boundary

Subagents, parallel execution, worktrees, hooks, permissions and persistent storage depend on host capabilities. Adapters detect these capabilities and state fallback behavior. Markdown cannot create unavailable runtime features.
