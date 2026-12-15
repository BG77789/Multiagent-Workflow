# MCA — Mathematical Correctness Architecture

## Purpose

MCA turns task intent into explicit, testable constraints before code is written. It aims to prevent invalid operations, detect violated assumptions and make acceptance depend on evidence rather than confidence.

It does not promise zero defects. A proof is only as strong as its specification, assumptions, model and trusted checker.

## Task contracts

Substantial tasks define observable behavior, functional/non-functional requirements, preconditions, postconditions, invariants, legal state transitions, interfaces, ownership, assumptions, risk and acceptance evidence. Use templates/TASK_CONTRACT.md and schemas/task-contract.schema.json.

## Contract reasoning

A Hoare-style contract is written as {P} operation {Q}: P is the precondition and Q is the postcondition. This notation guides reasoning; it is not itself a proof.

Example configuration update:
- Precondition: input parses and required identifiers are unique.
- Postcondition: requested key changes and unrelated entries remain equal.
- Invariant: credentials and unrelated model definitions are preserved.
- Failure behavior: invalid input leaves original state unchanged.

## Invariants

Identify relevant, observable properties. Examples: persisted records satisfy schema; unauthorized actors cannot access protected data; retries do not duplicate non-idempotent effects; terminal states cannot transition back without an explicit rule; files outside declared scope remain unchanged.

Avoid vague invariants such as "always secure." State the condition and how it is enforced/tested.

## Deterministic enforcement

Prefer static types, compiler checks, JSON Schema, database constraints, transactions, state-machine guards, permission checks, static analysis and contract/property tests. Enforcement belongs near the authority that owns the data or operation. Client checks do not replace server authorization.

## Formal methods

When critical behavior can be modeled precisely, consider Hoare logic, model checking, SMT/SAT solving, refinement types, theorem provers or proof assistants. Require named tool/version, model, assumptions and proof artifact. If no formal tool ran, state "formal proof not performed." Tests/static analysis are not mathematical proofs.

## Acceptance

~~~text
eligible(change) =
  authorized(change)
  AND contract_satisfied(change)
  AND mandatory_checks_passed(change)
  AND independent_review_complete(change)
  AND evidence_matches_candidate(change)
~~~

A false, blocked or unknown mandatory predicate means not verified. A user may accept documented residual risk where appropriate, but "accepted with risk" is not "verified."

## Certificate

Record candidate digest, task contract version, tools/configuration, checks/results, evidence paths/digests, proof artifacts if any, limitations and unverified areas. Validate with schemas/verification-certificate.schema.json. The certificate describes what was checked, not all possible behavior.
