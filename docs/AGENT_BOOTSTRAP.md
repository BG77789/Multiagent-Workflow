# One-shot agent installation

Repository: https://github.com/BG77789/Multiagent-Workflow

This is an execution procedure, not a request to write an installation tutorial. When a user supplies this repository as a setup task, install compatible workforce files into the current project by default, activate supported host features and verify the result.

## 1. Detect and inspect

- Identify current CLI/IDE and exact version.
- Confirm project root and whether user requested project-local or global installation. Default to project-local.
- Inspect Git status, existing instruction files, agent/skill locations, config and project records.
- Read README.md, AGENTS.md, this bootstrap and matching host integration guide.
- Inspect installer scripts before executing them.

## 2. Fetch and install

- Fetch repository into a temporary/source location; do not clone over the target project.
- Install AGENTS.md, agents/, skills/, templates/, schemas/ and relevant docs/architecture guidance in host-supported project-local locations.
- Adapt formats only as required by current host documentation. Preserve original role intent and existing user instructions.
- If a destination exists, merge non-conflicting content. If a safe merge cannot be performed, stop and ask before replacing it. Do not use force flags as a shortcut.
- Use native subagents where available. Otherwise retain specialist prompts and run sequentially.

## 3. Configure host

- Follow host-specific guidance and current official docs for the detected version.
- OpenCode only: Agent Workforce Bridge is optional and OpenCode V2-specific. Install only if compatible. Back up existing config; merge only required plugin/default-agent settings. Preserve providers, models, credentials, MCP and unrelated plugins.
- Codex, Claude Code, Cursor and other hosts: use native supported instructions/subagents/skills. Never copy OpenCode plugin/config into another host.
- Do not invent config keys or assume a feature exists because a role file mentions it.

## 4. Initialize project context

Use templates for project state, architecture, contracts, decisions, quality, bug reports and verification certificates. Fill only verified facts. Mark unknowns explicitly. Preserve existing records and decisions. Never fabricate stack details, tests or decisions.

## 5. Validate and activate

- On Windows, run scripts/validate.ps1 against source checkout; on other platforms perform equivalent required-file and JSON checks.
- Confirm host discovers orchestrator and specialist roles/skills.
- Reload host if required.
- Run a read-only delegation smoke test and inspect actual child-session traces.
- Verify that MCA task contracts and evidence templates are discoverable.
- Do not run mutation/fuzz campaigns during installation. Installation validation is not an application test.
- If no child sessions launched, report sequential fallback.

## 6. Report

Report host/version, installation scope, paths/files, config changes and backup paths (never secrets), validation commands/results, actual subagent evidence, plugin compatibility evidence and remaining limitations.

## Non-negotiable safeguards

- Do not overwrite/delete existing instructions, configs or user work without explicit approval and backup.
- Do not alter API keys, credentials, provider/model definitions, MCP servers or unrelated plugins.
- Do not run destructive commands, deploy, publish, commit or push as part of installation.
- Do not claim runtime compatibility, tests, formal proofs or delegation without direct evidence.
- Ask one focused question only if scope or an essential decision cannot be inferred safely.
