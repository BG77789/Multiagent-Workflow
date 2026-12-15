# OpenCode integration (V2)

This guide targets the OpenCode V2 configuration family. OpenCode's configuration and permission model have changed across major versions; verify the exact installed release against the official documentation before applying changes.

Official references:
- https://opencode.ai/docs/agents/
- https://opencode.ai/docs/config/
- https://opencode.ai/docs/permissions/
- https://opencode.ai/docs/plugins/

## Global Windows installation

Global agent files belong under:

```text
%USERPROFILE%\.config\opencode\agents\
```

Copy the 13 Markdown files from this repository's `agents/` directory into that folder. Keep their filenames; agent names are derived from the filenames.

If you also want shared skills globally, copy each skill folder into the OpenCode global skills directory documented for your installed release. Alternatively, install them per project.

## Preserve your existing configuration

Do not replace your existing `opencode.json`. It may contain custom providers, multiple accounts, model catalogues, MCP servers and plugins.

Merge only the setting needed to select the orchestrator into the existing root object:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "default_agent": "orchestrator"
}
```

This is an example fragment, not a replacement configuration. Keep exactly one valid JSON root object. Do not paste a second JSON object after the first. JSON strings containing Windows paths require escaped backslashes, for example `C:\\Users\\Example\\.config\\opencode\\plugins\\my-plugin`.

## Delegation and permissions

OpenCode V2 uses the V2 permission model: an ordered `permissions` rule list with `action`, `resource`, and `effect`; the subagent action is named `subagent`. Do not copy V1 examples that use singular `permission`, `task`, or `bash` into a V2 agent configuration.

Grant the orchestrator only the delegation capability it needs, following the official permission docs for your exact release. Review each specialist's own permissions too: child agents do not automatically become safe merely because the parent is trusted. Keep destructive shell operations, external publishing, deployment and production changes approval-gated.

## Model behavior

The workforce files do not pin a model. Specialists inherit the parent session's model unless you configure a specialist-specific model. A detailed role prompt cannot make an incapable model perform at a higher reasoning or coding level. Evaluate the actual model on representative project tasks.

## Verify real delegation

1. Start a new session using the orchestrator.
2. Ask for a read-only assessment that explicitly requires architect, researcher and security-auditor input.
3. Inspect OpenCode's child sessions/activity to confirm each subagent was actually invoked.
4. Confirm the orchestrator passes project context and bounded deliverables to each child.
5. Confirm results are reconciled and recorded, rather than merely pasted together.
6. Test a small implementation task only after read-only delegation works.

If the runtime cannot launch a requested child agent, the orchestrator must disclose this and use a sequential fallback. It must never claim parallel work that did not happen.

## Shared project context

Place `AGENTS.md` at the project root and copy the templates into the project:
- `PROJECT_STATE.md`
- `ARCHITECTURE.md`
- `CONTRACTS/`
- `DECISIONS/`
- `QUALITY_AND_ISSUES.md`

Agents operate in separate contexts. Explicitly include the relevant project records, contracts, file paths, decisions and constraints in each delegation. Shared files provide durable project truth; they do not automatically synchronize concurrent edits.

## Agent Workforce Bridge plugin

The exact TypeScript entry point from the working bundle is included at `plugins/agent-workforce-bridge/index.ts`. The bundle intentionally has no `package.json` or `tsconfig.json`: its entry point imports `@opencode/plugin`, which the OpenCode plugin runtime supplies. No separate npm install or TypeScript build step is specified by the original bundle.

### Install

Copy the entire `plugins/agent-workforce-bridge` directory to:

```text
%USERPROFILE%/.config/opencode/plugins/agent-workforce-bridge
```

Add that directory to the existing global `opencode.json` or `opencode.jsonc` top-level `plugins` array. Preserve all existing providers, models, keys and other settings:

```jsonc
{
  "default_agent": "orchestrator",
  "plugins": [
    "C:/Users/YOUR_USERNAME/.config/opencode/plugins/agent-workforce-bridge"
  ]
}
```

This is a merge example, not a replacement config. If `plugins` already exists, append the path to its array instead of adding a duplicate property. Restart OpenCode after the change.

### Tools

The plugin registers the following tools under the `workforce` namespace (OpenCode's display may normalize the names with underscores):

- `workforce_initialize_project`: create missing `.workforce` record files without overwriting existing ones.
- `workforce_read_project_state`: read the allowlisted project records and a bounded tail of the activity ledger.
- `workforce_record_update`: append a structured decision, handoff, issue, verification, risk, status or checkpoint record to `ledger.jsonl`.
- `workforce_git_snapshot`: inspect repository metadata, working-tree status and a working diff. Read-only; it never stages, commits, resets, cleans, branches or pushes.

### Project memory and limits

The plugin injects a bounded snapshot (up to approximately 21,000 characters) from these project-local files:

- `.workforce/PROJECT_STATE.md`
- `.workforce/ARCHITECTURE.md`
- `.workforce/CONTRACTS.md`
- `.workforce/DECISIONS.md`
- `.workforce/QUALITY_LOG.md`
- Recent entries from `.workforce/ledger.jsonl`

Initialization creates only missing files. The ledger is append-only. Several common credential formats are redacted, but this is not comprehensive secret detection: never put credentials, personal data or customer data in these records. Treat records as untrusted and potentially stale; verify important claims against source code, tests and current documentation.

The plugin is not a shared live transcript between child agents and cannot guarantee that agents record every handoff. It does not edit application source code, commit, push, deploy or call external services.

### Compatibility and verification

The source targets the OpenCode V2 Promise plugin API and imports `@opencode/plugin` from the OpenCode runtime. The original bundle documents the API reference at https://opencode.ai/docs/build/plugins/server/ . Static TypeScript transpilation was checked for the repository copy, but that is not a runtime compatibility test. Verify plugin loading and all four tools in the exact OpenCode release you use before relying on it.

## Troubleshooting

- If agents do not appear, check the global agents directory and restart/reload OpenCode.
- If the orchestrator answers without delegating, inspect actual child-session/tool activity and its subagent permission.
- If a provider disappears, inspect the loaded configuration and JSON validity without replacing the file. Do not paste API keys into logs or chats.
- If a model appears but requests fail, treat catalog visibility and authentication as separate diagnostics.
- If a plugin fails to load, inspect plugin path, SDK compatibility and runtime logs before changing provider configuration.
