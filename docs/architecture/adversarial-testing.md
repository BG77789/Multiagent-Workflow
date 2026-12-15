# AURA — Adaptive Uncertainty & Reliability Assessment

## Purpose

AURA assumes ordinary tests are incomplete and deliberately searches for counterexamples to the task contract. It combines generated tests, mutation analysis, independent investigation and regression learning.

It is not random chaos in the live application. Injected faults and code mutations run only in isolated test environments.

## Methods

| Method | Use | Caveat |
|---|---|---|
| Property-based testing | General properties over generated inputs | Properties must be correct |
| Fuzzing | Parsers, protocols, serializers and input boundaries | Requires bounded harness and minimization |
| Mutation testing | Whether tests detect controlled defects | Equivalent mutants distort scores |
| State-machine testing | Operation order, retries, cancellation, concurrency | Model must match valid behavior |
| Differential testing | Compare independent implementations | Oracles may share defects |
| Metamorphic testing | Test known output relations | Relations must be valid |
| Fault injection | Timeouts, outages, storage/dependency failures | Must be isolated |

## Safe mutation protocol

1. Record candidate revision and working-tree state.
2. Create disposable worktree, copy, container or isolated fixture.
3. Verify mutation target is inside disposable root.
4. Generate controlled mutants and run unchanged tests.
5. Record killed, survived, equivalent and invalid mutants separately.
6. Minimize failures and save evidence.
7. Discard disposable environment only after preserving evidence.
8. Confirm original working tree was not modified.

Never mutate active source, shared development, staging or production. Mutants must never enter delivery artifacts.

## Randomness and replay

Record seed/generator, candidate and harness revisions, runtime/OS, tool versions/configuration, strategy, limits, failing input and minimized reproducer. A failure without reproduction is a lead, not a confirmed defect.

## Mutation score

~~~text
score = killed_non_equivalent_mutants /
        (generated - equivalent - invalid) * 100
~~~

Always report numerator and denominator. A surviving mutant suggests a test gap, not automatically a product bug. Do not game the metric with meaningless assertions.

## Independent surprise

Use separate passes: blind investigator (contract + diff, no implementer diagnosis), adversarial tester (generated cases and sequences), QA (independent reproduction) and reviewer (integrated diff). Separate prompts do not guarantee statistical independence or correctness; evidence remains mandatory.

## Defect lifecycle

Confirmed defect -> minimized reproduction -> contract violation -> minimal fix -> regression test -> targeted rerun -> broader gate as risk requires -> quality log update.

Deduplicate findings. Track unique defects and new regression coverage, but never reward raw counts or false positives.

## Budgets and authorization

Bound time, cases, memory, CPU and retries. Stop at budget, critical failure, unsafe environment or no useful new coverage. Security, load, destructive, external-network and production-adjacent tests require explicit authorization and precise scope. Prefer synthetic data and local fixtures.
