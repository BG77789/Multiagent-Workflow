# One-shot agent installation

Repository: https://github.com/BG77789/Multiagent-Workflow

This is an execution procedure, not a request to write an installation tutorial. When a user supplies this repository as a setup task, install the compatible workforce into the current project by default, activate it using the host's native mechanisms, and verify the result.

## Execute in this order

### 1. Detect and inspect
- Identify the current CLI/IDE and exact version.
- Confirm the current project root and whether the user requested project-local or global installation. Default to project-local.
- Inspect Git status, existing instruction files, agent/subagent locations, skill locations, configuration, and project records.
- Read the root `README.md`, `AGENTS.md`, this bootstrap, and the matching `docs/integrations/<host>.md`.
- Inspect any installer script before executing it.

### 2. Fetch and install
- Clone or otherwise fetch this repository into a temporary/source location. Do not clone over the target project.
- Install `AGENTS.md`, `agents/`, `skills/`, `templates/`, and relevant architecture guidance in the host's supported project-local locations.
- Adapt formats only as required by current host documentation. Preserve the original role intent and all existing user instructions.
- If a destination exists, merge non-conflicting content. If a safe merge cannot be performed, stop and ask before replacing it. Do not use force flags as a shortcut.
- Use native subagents where available. Otherwise retain specialist prompts and run the workflow sequentially.

### 3. Configure the host
- Follow the host-specific integration guide and current official documentation for the detected version.
- OpenCode only: the Agent Workforce Bridge is optional and OpenCode V2-specific. Install it only if compatible. Back up the existing config, merge the plugin path and orchestrator default only where appropriate, preserve all providers/models/credentials/MCP/unrelated plugins, and restart/reload the host if required.
- For Codex, Claude Code, Cursor, and other hosts, use native project instructions/subagents/skills. Never copy OpenCode plugin files or config into another host.
- Do not invent config keys or assume a feature exists because a role file mentions it.

### 4. Initialize project context
- Use templates as starting points for project state, architecture, contracts, decisions, and quality/issue records.
- Inspect the actual codebase and fill only verified facts. Mark unknowns explicitly.
- Preserve existing records and user-authored decisions. Do not fabricate stack details, architecture, tests, or decisions.

### 5. Validate and activate
- On Windows, run `scripts/validate.ps1` against the source checkout; on other platforms perform equivalent required-file checks.
- Confirm that the host discovers the orchestrator and installed specialist roles/skills.
- Start or reload a fresh host session if required.
- Run a read-only smoke test: ask the orchestrator to delegate bounded analysis to at least two relevant specialists and synthesize the findings.
- Verify actual child sessions/subagent traces in the host. If no child sessions launched, report that and use a sequential fallback.
- Do not start unrelated implementation work; this task is installation and verification.

### 6. Report
Give a concise result containing:
- Host and version; project-local/global scope.
- Installed paths and files added/merged.
- Config changes and backup paths (never disclose secrets).
- Validation commands and observed results.
- Whether real subagent execution was observed.
- Plugin status and compatibility evidence, if applicable.
- Remaining limitations or actions requiring user approval.

## Non-negotiable safeguards
- Do not overwrite or delete existing project instructions, configs, or user work without explicit approval and a backup.
- Do not alter API keys, credentials, provider/model definitions, MCP servers, or unrelated plugins.
- Do not run destructive commands, deploy, publish, commit, or push as part of installation.
- Do not claim installation, runtime compatibility, tests, or delegation succeeded without direct evidence.
- Ask only one focused question if scope or an essential decision cannot be inferred safely.
