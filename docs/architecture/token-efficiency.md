# Token-efficient engineering policy

## Goal

Reduce unnecessary model context and calls without reducing verification, correctness, clarity or safety. Token minimization is not permission to skip required checks.

## Deterministic first

Use formatters, linters, compilers, type checkers, schema validators, static analysis, focused tests, Git diff/status and reproducible harnesses before LLM reasoning when they can answer the question. Ask agents to interpret unexplained failures, resolve ambiguity or design corrections—not manually perform deterministic checks.

## Bounded context packs

Each agent receives task contract, relevant invariants, exact files/symbols, interface definitions, architecture decisions, allowed scope, relevant defect evidence, expected artifacts and acceptance checks. Avoid full repository dumps, unrelated chat history, duplicate excerpts and full logs. Provide concise excerpts and paths to complete evidence.

## Delegation economics

Delegate only when expertise, independent verification or concurrency justifies context/coordination cost. Do not invoke all roles by default. Avoid duplicate research and overlapping file ownership. A trivial change may need one agent and deterministic checks, not a swarm.

## Progressive verification

1. Syntax, formatting and schema validation.
2. Lint, types and static analysis.
3. Focused unit tests.
4. Relevant integration tests.
5. Bounded property/fuzz/mutation campaigns.
6. Full end-to-end tests and independent review when risk requires.

A cheap pass never substitutes for a mandatory expensive check. Record skipped gates and reasons.

## Evidence and caching

Reuse results only when source revision, test inputs, tool version, configuration and relevant environment are unchanged. Invalidate when dependencies, compiler flags, harness or affected code change. Record cache provenance.

## Code quality

Prefer smallest coherent change. Avoid premature abstractions, duplicate helpers, unnecessary dependencies and speculative rewrites. Optimize hot paths only with measurements. Do not compress code or remove useful comments merely to reduce tokens.

## Handoffs

Return result, files changed, decisions/assumptions, exact commands and concise outputs, evidence paths/revision, defects/risks and next dependency. The orchestrator synthesizes once instead of asking every agent to repeat the same summary.
