# Multiagent Workflow

A project-first engineering workforce for serious software development: one orchestrator, 12 specialist agents, explicit ownership, architecture-first delegation, current-source research, shared project memory, and independent quality checks.

It is designed to help coding agents plan, research, build, integrate, test, and review software without pretending that every CLI supports the same agent features.

## Quick start — install it with one prompt

**Pick your coding CLI, open it in the project where you want the workforce installed, and paste the matching prompt.** The agent will fetch this repository, inspect your environment, install the compatible files, configure the host safely, initialize project context, and verify whether delegation actually works.

> Default scope is the **current project**. If you want a global installation across projects, say so in the prompt before running it.

### OpenCode CLI

Open an OpenCode session in your target project and paste:

```text
Install and activate https://github.com/BG77789/Multiagent-Workflow for this project. Follow docs/AGENT_BOOTSTRAP.md. Detect my OpenCode version, install the orchestrator and all compatible specialist agents and skills, and install the Agent Workforce Bridge only if it is compatible with this exact OpenCode V2 runtime. Back up and merge config changes; never replace my opencode.json or change providers, models, credentials, MCP servers, or unrelated plugins. Initialize project memory, restart/reload if needed, then run a read-only delegation smoke test and show evidence from actual child sessions. Execute the installation; don't just explain it. Report anything that cannot be verified.
```

### Codex CLI

Open Codex in your target project and paste:

```text
Set up the Multiagent Workflow from https://github.com/BG77789/Multiagent-Workflow in this project. Read docs/AGENT_BOOTSTRAP.md and docs/integrations/codex.md. Install the portable project instructions, adapt specialist roles and skills to the Codex capabilities available in this installed version, and preserve my existing AGENTS.md and configuration by merging rather than overwriting. Initialize project context and verify which subagent/delegation features are genuinely available. Run a read-only delegation smoke test if supported; otherwise configure an honest sequential fallback. Make the changes directly and report exact files, validation results, and limitations.
```

### Claude Code CLI

Open Claude Code in your target project and paste:

```text
Install the Multiagent Workflow from https://github.com/BG77789/Multiagent-Workflow into this project. Follow docs/AGENT_BOOTSTRAP.md and docs/integrations/claude-code.md. Convert the orchestrator and 12 specialist roles into Claude Code's currently supported project subagents and skills, and integrate the shared instructions without replacing my existing CLAUDE.md or project rules. Preserve existing work and permissions. Initialize project context, verify the subagents are discoverable, then run a read-only delegation smoke test and show evidence of actual subagent runs. Perform the setup rather than returning a tutorial; report unsupported features honestly.
```

### Cursor

Open Cursor Agent in your target project and paste:

```text
Set up https://github.com/BG77789/Multiagent-Workflow in this project. Read docs/AGENT_BOOTSTRAP.md and docs/integrations/cursor.md. Detect the installed Cursor capabilities and install/adapt the shared project rules, specialist roles, and skills using supported native formats. Preserve existing Cursor rules and project instructions; merge safely and do not replace settings. Initialize project context and test real delegation if this version supports it. If native subagents are unavailable, provide a transparent sequential workflow. Make the safe changes directly and report what was verified.
```

### Any other coding agent / IDE

Open the agent in the target project and paste:

```text
Install and activate the Multiagent Workflow from https://github.com/BG77789/Multiagent-Workflow. Read docs/AGENT_BOOTSTRAP.md and docs/integrations/generic.md. Detect your host and version, use its native project-instruction, subagent, and skill formats, and install the compatible parts into this project. Preserve existing files and settings. Initialize project context, run validation, and prove real delegation if supported. Do the setup directly; do not merely summarize the repository. Clearly report any unsupported capability.
```

**What the one-shot setup does:** fetches the workforce, detects the host/version, installs compatible roles and skills, preserves existing instructions/config, initializes project records, checks discoverability, and performs a read-only delegation test. It does not silently overwrite files, alter credentials/providers, deploy, or push commits. If a host cannot run true subagents, the setup must say so and use a sequential fallback.

---

## The workforce

One orchestrator coordinates 12 specialists:

| Specialist | Responsibility |
|---|---|
| Architect | System boundaries, data ownership, contracts, integration coherence |
| Frontend | User-directed UI discovery, implementation, accessibility, visual QA |
| Backend | APIs, domain logic, persistence, reliability, client integration |
| Mobile | Android/iOS behavior, native UX, lifecycle, device compatibility |
| AI/ML | Model/provider research, inference, RAG, evaluation, privacy and cost |
| DevOps | Reproducible builds, CI/CD, releases, useful Git checkpoints |
| QA | Risk-based testing, reproducible defects, evidence and retesting |
| Researcher | Current sources, comparable repositories, standards, licences |
| Code Reviewer | Independent requirement, architecture, security and diff review |
| Rust/C/C++ | Native systems, memory safety, ABI and toolchain compatibility |
| Security Auditor | Authorized threat modeling, defensive validation and remediation |
| Systems Engineer | OS/runtime internals, hardware and platform integration |

### How the workflow operates

1. **Understand before changing:** inspect the project, constraints, tests, and existing work.
2. **Architecture before parallel work:** establish ownership, data flow, interfaces, and acceptance criteria.
3. **Delegate bounded tasks:** give each specialist a clear scope, inputs, outputs, and verification criteria.
4. **Research changing facts:** check current documentation, versions, SDKs, model availability, security advisories, and licences.
5. **Integrate end to end:** verify that components work together in the correct project layers.
6. **Challenge the result:** QA and code review independently inspect the integrated change.
7. **Report evidence:** distinguish executed tests from assumptions, and real delegation from sequential fallback.

## Repository map

- `AGENTS.md` — shared project-wide agent contract.
- `agents/` — orchestrator and 12 specialist role definitions.
- `skills/` — reusable task playbooks.
- `docs/architecture/` — delegation, shared memory, and quality gates.
- `docs/integrations/` — host-specific setup guidance.
- `docs/AGENT_BOOTSTRAP.md` — one-shot installation and verification procedure.
- `plugins/agent-workforce-bridge/` — optional OpenCode V2 project-memory plugin.
- `templates/` — project state, architecture, contracts, decisions, and issue records.
- `scripts/` — PowerShell structure validation and portable file-copy helper.
- `examples/` — sample delegated task.

## Host support and important limits

The portable core is Markdown. Native subagent formats, permissions, skill discovery, and parallel execution vary by host and version. The OpenCode bridge is OpenCode-specific and must not be installed into other CLIs. No agent prompt can create a feature the host does not expose.

The OpenCode bridge is a runtime-loaded TypeScript plugin. The source bundle does not include `package.json` or `tsconfig.json`; OpenCode supplies the `@opencode/plugin` runtime import. Static TypeScript transpilation passed for the repository copy, but runtime compatibility must be verified against the exact installed OpenCode V2 build.

## Safety

- Preserve existing project instructions and user changes.
- Back up configuration before editing; merge only required keys.
- Never modify provider credentials, model catalogues, API keys, MCP settings, or unrelated plugins.
- Do not run destructive replacement, deployment, publishing, or Git push without approval.
- Never store secrets or personal/customer data in project memory.
- Do not claim tests, builds, or subagent runs that were not observed.

## Debugging and recovery

If setup does not complete, ask the coding agent to run this diagnostic prompt:

```text
Debug the Multiagent Workflow installation without reinstalling or overwriting anything. Read docs/AGENT_BOOTSTRAP.md and the integration guide for this host. Inspect the current host/version, project root, installed agent and skill paths, config syntax, plugin/runtime logs where applicable, and Git working-tree status. Identify the first failing step and its exact evidence. Check whether the orchestrator and specialists are discoverable, whether delegation permissions are present, and whether child sessions really launch. Do not change providers, models, credentials, MCP settings, unrelated plugins, or existing instructions. Propose the smallest reversible fix, explain its impact, and ask before applying any change that replaces existing content. After an approved fix, rerun only the failed validation and report the result.
```

### Common checks

1. **Agent not found:** confirm the host's expected directory and filename/frontmatter format; restart or reload the CLI after installation.
2. **Orchestrator runs but does not delegate:** inspect subagent availability, permissions, and actual child-session/tool traces. A role prompt alone does not grant runtime permissions.
3. **Existing instructions changed:** stop; restore from the install-time backup or Git, then merge the workforce contract manually. Do not rerun with force.
4. **OpenCode plugin fails to load:** confirm OpenCode V2 compatibility, plugin path, runtime logs, and whether the plugin is enabled in the existing config. Do not add a standalone npm build unless the installed runtime's official docs require it.
5. **Provider/model disappeared:** check JSON/JSONC validity and config merge history. Do not replace the config or paste credentials into logs.
6. **Validation fails:** run `scripts/validate.ps1` from the repository on Windows, or check the required files listed inside it on other platforms. Fix missing/corrupt files rather than suppressing the check.
7. **No parallel agents supported:** use the documented sequential workflow and report that parallel delegation is unavailable in this host/version.

## Licence

GNU Lesser General Public License v3.0. See [LICENSE](LICENSE).
