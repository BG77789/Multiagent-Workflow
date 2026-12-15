# Example: parallel feature workflow

## User request
Add a profile page that displays account details and allows editing the display name.

## Preflight
The orchestrator inspects app structure, auth model, API contracts, design system, tests, and Git status. Ask about visual direction only if existing product conventions do not answer it.

## Contract first
Architect/backend define the authenticated profile read/update contract, validation, error shape, and authorization behavior. Record it before parallel implementation.

## Delegation
- Backend: implement endpoints and tests against the contract.
- Frontend: build UI against the same contract using existing design tokens.
- QA: prepare acceptance and error-state test matrix independently.
- Researcher: investigate only if current external facts are needed.

## Integration and verification
One integrator resolves contract drift. Test read/update, unauthorized access, invalid input, loading/error/success states, accessibility, build, and relevant regressions. Reviewer inspects the integrated diff.

## Delivery
Report changed files, actual commands/results, limitations, and unverified environments.