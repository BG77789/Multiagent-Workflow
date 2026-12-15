# Quality gates

Apply gates proportional to risk and scope.

## Before implementation
- Requirements and acceptance criteria are clear.
- Existing behavior and user changes are understood.
- Architecture and interfaces are agreed for cross-module work.
- Security/privacy and migration risks are considered.

## Before integration
- Specialist handoffs identify changed files and test evidence.
- Contracts match across consumers and providers.
- Conflicts and duplicate implementations are resolved.
- Dependencies and version constraints are checked.

## Before delivery
- Relevant unit/integration/build checks actually run.
- QA tests acceptance criteria and regression paths.
- Reviewer inspects the integrated diff independently.
- Security-sensitive changes receive appropriate defensive review.
- Documentation and project records reflect actual behavior.
- Remaining failures, limitations, and unverified environments are disclosed.

A gate may be waived only with a recorded reason and explicit risk acceptance by the user where appropriate.
