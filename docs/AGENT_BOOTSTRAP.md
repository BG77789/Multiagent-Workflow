# One-shot agent installation

Repository: https://github.com/Unemployedzoxy/Multiagent-Workflow

This is an execution procedure, not a request to write an installation tutorial. When a user supplies this repository as a setup task, install compatible workforce files into the current project by default, activate supported host features and verify the result.

## 1. Detect and inspect

- Identify current CLI/IDE and exact version.
- Confirm project root and whether user requested project-local or global installation. Default to project-local.
- Inspect Git status, existing instruction files, agent/skill locations, config and project records.
- Read README.md, AGENTS.md, this bootstrap and matching host integration guide.
- Inspect installer scripts before executing them.

## 2. Fetch, detect existing installs, and install/update

Treat setup as idempotent: the same setup prompt must work for a first install and a later update.

- Fetch canonical `main` into a temporary/source location; never clone over the target project.
- Inventory **all relevant scopes before copying**: project-local agents/skills, global host agents/skills, plugins, manifests, and older pre-manifest installs. On OpenCode, duplicate IDs have precedence semantics; do not assume a second copy is harmless.
- Build an ID collision table for the canonical workforce versus already loaded agents/skills. Classify exact IDs, known aliases/near-duplicates, and unrelated user roles. Never silently create a shadowed/expanded workforce.
- Determine the fetched upstream commit SHA. If the manifest records the same SHA, validate the install instead of reinstalling blindly.
- If upstream is newer, update workforce-managed files while preserving user-owned configuration and unrelated files. If a managed file has local edits, merge safely or stop and report the conflict; never silently discard them.
- If an older install has no manifest, inspect/adopt it carefully. When it is recognizably an earlier Multiagent Workflow installation, prefer **upgrading that canonical installation in its existing scope** rather than installing a second full workforce at another scope.
- For OpenCode, if a global workforce already supplies the canonical roles/skills, do not also install a duplicate project-local roster by default. Keep project-local `.workforce/` for project state/evidence and use the one effective canonical workforce. Ask only when identity/scope cannot be established safely.
- Reconcile known role aliases (for example reviewer/code-reviewer, security/security-auditor, systems/systems-engineer, rust-cpp/rust-c-cpp) during migration. Do not delete an unrelated user-defined role merely because its name is similar.
- After install/update, write `.workforce/install-manifest.json` containing canonical repository URL, upstream commit SHA, install timestamp, scope, detected host/version, and managed component names. Never store secrets.
- If GitHub redirects an old repository URL to the same repository, record the canonical URL and continue rather than creating a duplicate installation.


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

Initialize project records at these canonical paths: `.workforce/PROJECT_STATE.md`, `.workforce/ARCHITECTURE.md`, `.workforce/CONTRACTS/`, `.workforce/DECISIONS/`, `.workforce/QUALITY_AND_ISSUES.md`, and `.workforce/certificates/`. Agent instructions must refer to these paths rather than ambiguous project-root files. Fill only verified facts. Mark unknowns explicitly. Preserve existing records and decisions. Never fabricate stack details, tests or decisions.

## 5. Validate and activate

- On Windows, run scripts/validate.ps1 against source checkout; on other platforms perform equivalent required-file and JSON checks.
- Confirm host discovers orchestrator and specialist roles/skills.
- Reload host if required.
- Run a read-only delegation smoke test and inspect actual child-session traces.
- Verify that MCA task contracts and evidence templates are discoverable.
- Validate on a case-sensitive path model: canonical directories are exactly `.workforce/CONTRACTS`, `.workforce/DECISIONS`, and `.workforce/certificates`. Do not rely on Windows case-insensitivity.
- Before activation, verify agent/skill ID collisions again and report the final effective roster.
- Do not run mutation/fuzz campaigns during installation. Installation validation is not an application test.
- If no child sessions launched, report sequential fallback.

## 6. Report

State whether the result was a fresh install, already-current validation, or update. Report previous/new upstream commit SHAs when known, locally modified managed files, merge/conflict decisions, and the manifest path.


Report host/version, installation scope, paths/files, config changes and backup paths (never secrets), validation commands/results, actual subagent evidence, plugin compatibility evidence and remaining limitations.

## Non-negotiable safeguards

- Do not overwrite/delete existing instructions, configs or user work without explicit approval and backup.
- Do not alter API keys, credentials, provider/model definitions, MCP servers or unrelated plugins.
- Do not run destructive commands, deploy, publish, commit or push as part of installation.
- Do not claim runtime compatibility, tests, formal proofs or delegation without direct evidence.
- Ask one focused question only if scope or an essential decision cannot be inferred safely.
