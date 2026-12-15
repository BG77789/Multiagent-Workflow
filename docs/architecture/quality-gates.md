# Quality gates

Evaluate gates against the exact candidate revision. Scale test depth to risk, but never silently waive required evidence.

## Gate 0 — scope and safety

Outcome, scope, existing Git/user changes, allowed files, exclusions and approval boundaries are clear. Costly, external, destructive, security and load tests are authorized.

## Gate 1 — specification (MCA)

Task contract exists for substantial work. Requirements are observable and consistent. Preconditions, postconditions, invariants, interfaces, ownership, legal transitions, assumptions and acceptance evidence are recorded.

## Gate 2 — implementation and deterministic checks

Change is the smallest coherent implementation. Relevant formatting, lint, type, schema, static-analysis, build and focused unit checks actually run. Dependencies and compatibility are checked. Unrelated user changes remain untouched.

## Gate 3 — AURA challenge

For meaningful changes, select suitable property, fuzz, mutation, state-machine, differential/metamorphic or fault-injection tests. Record seed, revision, tools, versions, budget and reproduction. Mutations/faults run only in disposable environments. Report equivalent/invalid/surviving mutants separately.

Omit a check only with a reason; do not describe omission as pass. High-risk changes require stronger campaigns.

## Gate 4 — independent verification

QA tests integrated behavior. Blind investigation challenges assumptions. Code review inspects actual diff and surrounding code. Verification Engineer checks invariants, provenance and certificate completeness. Findings are deduplicated and reproducible where possible.

## Gate 5 — defect closure

Blocking defects are fixed or explicitly unresolved. Add regression tests for confirmed failures where practical. Rerun affected checks. Environment/test failures are not product passes.

## Gate 6 — evidence and acceptance

Certificate validates against schema and ties to candidate digest. Required checks pass; skipped/blocked/inconclusive remain visible. No blocking issue remains unless an authorized exception is recorded. Project records reflect actual behavior.

## Result vocabulary

- Passed: executed and condition satisfied.
- Failed: executed and condition violated.
- Blocked: could not execute due to prerequisite/environment.
- Skipped/not-run: not executed.
- Inconclusive: did not establish pass/fail.
- Accepted with risk: authorized exception; not equivalent to verified.

A risk exception records risk, impact, mitigation, approver and revisit date. It cannot be relabelled as pass.
