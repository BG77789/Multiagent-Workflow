# OpenCode integration (V2)

Verify the exact installed release against official docs before changing configuration.

Official references:
- https://opencode.ai/docs/agents/
- https://opencode.ai/docs/config/
- https://opencode.ai/docs/permissions/
- https://opencode.ai/docs/plugins/

## Install agents

Copy the 15 Markdown files (one orchestrator and 14 specialists) from agents/ into the OpenCode agents directory documented for the installed release. Preserve filenames/frontmatter. Install skills using the documented skills directory.

## Preserve configuration

Never replace opencode.json. Merge only required settings into the existing JSON/JSONC structure. Preserve providers, model catalogues, credentials, MCP servers and unrelated plugins. Back up first. Do not invent keys or copy V1 permission examples into V2.

## Delegation

Verify actual V2 subagent permission and discovery behavior. Child roles do not automatically become safe because the parent is trusted. Keep destructive shell operations, publishing, deployment and production changes approval-gated. If child sessions cannot launch, disclose and use sequential workflow.

## MCA/AURA

The portable MCA/AURA system is expressed through task contracts, schemas, role instructions, deterministic tools and evidence templates. Detect whether the host has shell, test, worktree, container, schema-validation and formal-method tools; do not assume availability.

The optional Agent Workforce Bridge below provides project-memory and read-only Git snapshot tools only. It does not run mutation testing, fuzzing, formal proofs or certificate enforcement.

## Verify delegation

Start a fresh orchestrator session; request read-only work requiring relevant specialists; inspect child-session traces; confirm bounded packets and distinct handoffs. If no child sessions launched, report sequential fallback.

## Shared context

Use AGENTS.md and project records for state, architecture, contracts, decisions and quality history. Explicitly pass relevant records to child agents; separate contexts do not automatically synchronize concurrent edits.

## Agent Workforce Bridge

The optional OpenCode V2 plugin provides bounded .workforce/ project-memory injection, initialization of missing records, append-only ledger updates and read-only Git snapshots. It does not modify source, stage, commit, push, deploy, call external services or execute MCA/AURA campaigns.

Redaction is not comprehensive. Never store secrets or private/customer data. Verify runtime compatibility and tool behavior in the exact OpenCode version.
