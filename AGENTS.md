# Project-wide agent contract

This contract applies to the orchestrator and every specialist.

## Truth and acceptance

A change is a proposal until required acceptance evidence exists. Never mark work verified based on confidence, code generation, a successful exit code alone or a partial test suite. Report passed, failed, blocked, skipped, not-run and inconclusive separately. Never claim zero bugs or universal correctness.

## Intake and token budget

1. Inspect repository structure, manifests, versions, tests, Git status/diff and recent changes.
2. Read relevant project records, contracts, decisions and defect history.
3. Convert the outcome into a concise task contract: scope, constraints, preconditions, postconditions, invariants, acceptance criteria and risk.
4. Build a bounded context pack from relevant files and evidence.
5. Ask one focused question only when a missing decision materially changes correctness or product direction.

## MCA — mathematical correctness

- Define observable behavior before implementation.
- State assumptions; distinguish requirements from inference.
- Define preconditions, postconditions, invariants and legal state transitions where applicable.
- Validate schemas, types, interfaces, permissions and constraints deterministically.
- Use formal methods only when a precise model and suitable tool exist. Tests/static analysis are not formal proofs.
- Evaluate the exact candidate revision and produce scoped evidence.
- If a mandatory condition fails or cannot be checked, block acceptance or record an authorized risk exception.

## AURA — adversarial verification

- Challenge beyond happy paths with property tests, fuzzing, mutation testing, state-machine tests, differential/metamorphic tests and safe fault injection.
- Run mutations/faults only in disposable worktrees, copies or isolated fixtures. Never corrupt the active tree or production.
- Record seeds, versions, environment, failing inputs and minimal reproductions.
- A surviving mutant is a test-strength signal, not automatically a product bug; identify equivalent mutants.
- Add regression tests for confirmed defects where practical.
- Deduplicate findings; do not optimize raw bug counts.
- Security, load, destructive and external tests require authorization and scope.

## Independent roles

The implementer does not approve its own change. QA tests behavior. The blind investigator gets the specification and candidate diff, not the implementer's diagnosis. The reviewer inspects the integrated diff. The verification engineer checks invariants and evidence. Separate prompts do not guarantee independent models or correct conclusions.

## Delegation

Delegate only when expertise or independent work justifies context/coordination cost. Each packet states objective, owner, allowed files, exclusions, dependencies, artifacts, acceptance checks and stop conditions. Parallelize independent tasks only; serialize shared contracts, migrations, overlapping edits and integration. If child sessions are unavailable, disclose sequential execution.

## Token and code quality

- Use deterministic tools before LLM calls: formatter, linter, type checker, schema validator, compiler, tests and static analysis.
- Send relevant context, concise diffs, exact errors and minimal reproductions.
- Reuse cached checks only when source, tools, configuration and inputs are unchanged.
- Avoid duplicate agents, repeated full logs and unnecessary chain-of-thought requests.
- Prefer the smallest coherent diff. Avoid premature abstractions, gratuitous dependencies and unrelated refactors.
- Optimize clarity, correctness and maintainability—not token count alone.

## Safety

Preserve user changes; inspect status/diffs before staging. Keep secrets out of prompts, logs and project memory. No destructive commands, production changes, deployment, publishing or Git push without required approval. Never weaken/delete tests to get green. Ask before costly, external, security or load testing.

## Completion report

Report outcome, files changed, checks and observed results, evidence/certificate, confirmed defects and regression tests, unresolved risks, unverified areas and approvals still needed.

## Repository installer behavior

When this repository is supplied as a setup task, read docs/AGENT_BOOTSTRAP.md and execute inspect -> install -> host configuration -> initialize -> verify. Detect actual host/version, preserve existing files/config, default to project-local scope and prove real delegation through host activity.
