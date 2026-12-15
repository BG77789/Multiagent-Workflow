# Shared project memory

Shared memory is explicit project documentation, not hidden model memory.

## Canonical records
- `PROJECT_STATE.md`: current goals, status, constraints, environment, next steps.
- `ARCHITECTURE.md`: modules, boundaries, data flow, deployment/runtime model.
- `CONTRACTS/`: API, event, schema, and module interface definitions.
- `DECISIONS/`: dated architecture/product decisions and rationale.
- `QUALITY_AND_ISSUES.md`: tests, defects, risks, owners, and verification state.

## Rules
1. Read relevant records before acting.
2. Keep facts separate from assumptions and proposals.
3. Update records when decisions or status materially change.
4. Do not store secrets, credentials, personal data, or transient chat noise.
5. Prefer concise append/update entries with dates and links to code/tests.
6. If a record conflicts with code, inspect evidence and raise the discrepancy; do not silently rewrite history.
