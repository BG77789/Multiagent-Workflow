# OpenCode integration (V2)

Verify the exact installed release against official docs before changing configuration.

Official references:
- https://opencode.ai/docs/agents/
- https://opencode.ai/docs/config/
- https://opencode.ai/docs/permissions/
- https://opencode.ai/docs/plugins/

## Install or migrate agents

Before copying, inventory both OpenCode global and project-local agent/skill sources and determine the effective IDs. OpenCode precedence can make a project definition shadow a global definition, so duplicate IDs are not an acceptable default.

If a recognizable older Multiagent Workflow is already installed globally, prefer upgrading/adopting that global installation rather than adding the complete roster again at project scope. Reconcile canonical IDs and known legacy aliases, preserve unrelated user agents, and report every collision. A project may still override a role intentionally, but that must be an explicit, documented decision.

Install the 15 Markdown files (one orchestrator and 14 specialists) only into the chosen canonical OpenCode agent scope. Install skills in the matching supported skills scope. OpenCode skill IDs are path-derived and case-sensitive; keep repository skill directory IDs lowercase kebab-case and unique.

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

Use AGENTS.md and canonical project records under `.workforce/` for state, architecture, contracts, decisions, certificates and quality history. Explicitly pass relevant records to child agents; separate contexts do not automatically synchronize concurrent edits.

## Agent Workforce Bridge

The optional OpenCode V2 plugin provides bounded .workforce/ project-memory injection, initialization of missing records, append-only ledger updates and read-only Git snapshots. It does not modify source, stage, commit, push, deploy, call external services or execute MCA/AURA campaigns.

Redaction is not comprehensive. Never store secrets or private/customer data. Verify runtime compatibility and tool behavior in the exact OpenCode version.
