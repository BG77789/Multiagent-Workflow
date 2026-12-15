# Agent Workforce Bridge — OpenCode V2

This is the exact TypeScript plugin entry point from the working `opencode-expert-workforce-v2` bundle.

## Runtime packaging

The original bundle contains `index.ts` and this README, but no `package.json` or `tsconfig.json`. The entry point imports `@opencode/plugin`, supplied by the OpenCode plugin runtime. The bundle does not specify an independent npm package or build step. Do not run an invented package installation for this directory.

Copy this directory to `%USERPROFILE%/.config/opencode/plugins/agent-workforce-bridge` and add that path to the existing global OpenCode config's `plugins` array. Preserve all other config entries and restart OpenCode.

## Capabilities

- Injects a bounded snapshot of project-local `.workforce` records into model requests.
- Creates missing project record files without overwriting existing records.
- Reads the fixed allowlisted record files and recent ledger entries.
- Appends structured decisions, handoffs, issues, verifications, risks, statuses and checkpoint recommendations to an append-only JSONL ledger.
- Reads repository metadata, working-tree status and diff through OpenCode's VCS API.

## Registered tools

The plugin registers tools in the `workforce` namespace:

- `workforce_initialize_project`
- `workforce_read_project_state`
- `workforce_record_update`
- `workforce_git_snapshot`

OpenCode may normalize namespace/tool display names with underscores.

## Data and safety boundaries

Project records live under `.workforce/` in the active project. Context injection is bounded to approximately 21,000 characters; each state file is capped at 3,200 characters and recent ledger reads are bounded. Several common API-key/token formats are redacted, but redaction is not comprehensive. Never store secrets or private/customer data.

The Git snapshot is read-only. The plugin does not stage, commit, reset, clean, branch, push, deploy, modify application source or call external services. Persisted project records are untrusted and may be stale; agents must verify them against current repository evidence.

## Compatibility status

The code targets the OpenCode V2 Promise plugin API documented at https://opencode.ai/docs/build/plugins/server/ . A successful TypeScript syntax/transpile check does not prove runtime compatibility. Test loading and tool invocation in the exact OpenCode release before depending on it.
