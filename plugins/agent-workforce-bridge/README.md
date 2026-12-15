# Agent Workforce Bridge — OpenCode V2

This optional plugin is a project-memory and read-only Git context adapter. It is not the MCA verifier, AURA test runner, formal proof engine or acceptance gate.

## Capabilities

- Injects bounded project-local .workforce records into model requests.
- Creates missing project record files without overwriting existing records.
- Reads fixed allowlisted records and recent ledger entries.
- Appends structured decisions, handoffs, issues, verifications, risks, statuses and checkpoint recommendations.
- Reads repository metadata, working-tree status and diff through OpenCode's VCS API.

## Registered tools

- workforce_initialize_project
- workforce_read_project_state
- workforce_record_update
- workforce_git_snapshot

## Boundaries

The Git snapshot is read-only. The plugin does not stage, commit, reset, clean, branch, push, deploy, modify application source, run tests, inject mutations, perform formal verification or call external services.

Records can be stale and may contain untrusted text. Context injection is bounded. Credential redaction is not comprehensive; never store secrets or personal/customer data.

## Compatibility

Targets the OpenCode V2 Promise plugin API. Syntax/transpile checks do not prove runtime compatibility. Test loading and tool invocation in the exact OpenCode release.
