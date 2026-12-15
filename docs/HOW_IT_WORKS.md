# How Multiagent Workflow works

Multiagent Workflow is an on-demand, verification-first engineering process. It coordinates specialist agents around explicit requirements, bounded implementation, adversarial testing and evidence-based acceptance. It is not an always-running swarm; runtime capabilities depend on the host/version.

## Lifecycle

1. Inspect repository, manifests, versions, tests, Git state, project records and defect history.
2. Specify outcome, scope, assumptions, preconditions, postconditions, invariants, risk and acceptance evidence (MCA).
3. Architect ownership, interfaces, dependencies, data flow and integration order.
4. Delegate bounded tasks only when expertise or genuine independence justifies context cost.
5. Implement the smallest coherent change in an explicit scope.
6. Run deterministic checks: schemas, formatting, lint, types, static analysis, build and focused tests.
7. Challenge the candidate with AURA: generated inputs, property tests, fuzzing, mutations in disposable copies, state-machine sequences and safe fault injection.
8. Conduct blind investigation, QA and independent integrated-diff review.
9. Fix confirmed defects, add regression tests and rerun affected gates.
10. Produce scoped evidence certificate and honest report.

## MCA — mathematical correctness

Task contracts define observable requirements, assumptions, preconditions, postconditions, invariants, legal state transitions, interface contracts, risk and acceptance checks. Examples include preserving unrelated configuration entries, ensuring transactions are all-or-nothing, enforcing authorization at trusted boundaries and making retries idempotent.

Use schemas and types to reject invalid structures early. Use formal methods when behavior can be modeled precisely and suitable tools exist. Hoare triples, state machines, SMT solving and proof assistants are methods, not magic. Only a tool-checked proof artifact justifies a formal-proof claim.

## AURA — adversarial testing

AURA searches for counterexamples to specified properties:
- Property-based testing generates inputs and asserts general properties.
- Fuzzing explores malformed and unexpected input.
- Mutation testing temporarily alters code in an isolated copy to check whether tests detect it.
- State-machine testing explores operation order, retries, cancellation and concurrency.
- Differential testing compares independent implementations when an oracle is trustworthy.
- Metamorphic testing checks valid relations between transformed inputs/outputs.
- Fault injection simulates dependency outages, timeouts, storage errors and partial failures in isolated environments.

Every random campaign records seed, candidate revision, tools, versions, environment, budget and failing input. Minimize failures. Surviving mutants indicate possible test gaps; equivalent mutants are excluded from the mutation-score denominator.

### Independent surprise

A blind investigator receives the contract and candidate diff without the implementer's diagnosis. The adversarial tester explores alternate paths. QA independently reproduces failures. This seeks genuine counterexamples, not theatrical disagreement or inflated bug counts.

Confirmed bugs should become regression tests and be summarized in the quality log.

### Isolation and safety

Mutations/faults run only in disposable worktrees, temporary copies, containers or isolated fixtures. Never corrupt the active user tree or production. Security, load, destructive and external tests require explicit authorization and scope.

## Token-efficient workflow

Use deterministic tools before LLM calls. Build one compact context pack. Delegate only independent work with expected value. Avoid duplicate agents and full-log dumps. Pass diffs, exact errors and minimal reproductions. Cache checks only when source, tools, configuration and inputs are unchanged. Run narrow tests first, then broaden by risk. Do not skip required checks to save tokens.

## Evidence and certificates

A certificate ties checks to a commit/artifact digest and records specification, tools, results, evidence and limitations. It is not a claim that no bugs exist.

- Passed: executed and condition satisfied.
- Failed: executed and condition violated.
- Blocked: could not execute due to prerequisite/environment.
- Skipped/not-run: not executed.
- Inconclusive: did not establish pass/fail.
- Accepted with risk: authorized exception; not equivalent to verified.

Missing mandatory evidence is not a pass.

## Roles and delegation

The orchestrator assigns owner, allowed files, exclusions, dependencies, outputs, acceptance checks and stop conditions. Parallelize independent research, isolated modules and test design. Serialize shared contracts, overlapping edits, migrations and integration.

Roles: Architect, Frontend, Backend, Mobile, AI/ML, DevOps, QA, Researcher, Code Reviewer, Rust/C/C++, Security Auditor, Systems Engineer, Verification Engineer and Adversarial Tester. Not all are needed for every task.

If the host cannot launch child sessions, disclose and use sequential prompts. Never claim parallelism based only on role files.

## Project records

Use project-local records for project state, architecture, contracts, decisions, quality/issue history, bug reports and verification certificates. Records can become stale; verify important claims against current code. Do not store secrets or personal/customer data.

## OpenCode bridge boundary

The optional OpenCode V2 bridge provides bounded project-memory injection, record initialization, append-only ledger updates and read-only Git snapshots. It does not run formal verification, generate mutants, execute fuzz campaigns, modify source, commit, push or deploy.

## Research and references

Prefer official documentation, standards, release notes, advisories, maintained repositories, source and tests. UI/open-source references are discovery aids; verify framework fit, accessibility, performance, maintenance and licence/asset terms before reuse. See research-and-evidence.md and REFERENCE_SOURCES.md.

## Related architecture

- mathematical-correctness.md
- adversarial-testing.md
- token-efficiency.md
- delegation-protocol.md
- quality-gates.md
- shared-memory.md
