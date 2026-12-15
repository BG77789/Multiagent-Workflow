# Multiagent Workflow

A project-first engineering workforce: one orchestrator, 12 deep specialist roles, explicit technical ownership, current-source research, shared project records, and independent verification.

This repository is both a portable set of agent instructions and a set of host-specific integration guides. It does not claim that every coding app supports identical subagent, plugin, or permission behavior.

## What this workforce is designed to prevent

- Specialists producing locally working code in the wrong layer or module.
- Frontend and backend implementations drifting because no one established a contract.
- UI work beginning before the user has approved the visual direction.
- Mobile features being copied from screenshots without studying real implementations or platform lifecycle.
- Model/API/security advice based on stale or invented information.
- QA saying "looks good" without precise defects, reproduction steps, owners, and acceptance criteria.
- Git history being flooded with tiny commits—or risky changes happening without a useful recovery checkpoint.
- Agents claiming they delegated, tested, benchmarked, or verified something they did not actually run.

## Team

One primary orchestrator leads 12 specialists:

| Specialist | Owns |
|---|---|
| Architect | System boundaries, placement, data ownership, contracts, integration coherence |
| Frontend | User-directed design discovery, UI engineering, accessibility, responsive and visual QA |
| Backend | Secure APIs, domain logic, persistence, reliability, client integration |
| Mobile | Android/iOS platform behavior, native UX, lifecycle, device compatibility |
| AI/ML | Current model/provider research, inference, RAG, evaluation, privacy and cost |
| DevOps | Reproducible builds, CI/CD, release operations, intelligent Git checkpoints |
| QA | Risk-based testing, precise defects, evidence, ownership and retesting |
| Researcher | Current sources, comparable repositories, standards, licensing and trade-offs |
| Code Reviewer | Independent requirement, architecture, security and diff review |
| Rust/C/C++ | Native systems implementation, memory safety, ABI and toolchain compatibility |
| Security Auditor | Authorized threat modeling, defensive validation and remediation |
| Systems Engineer | Windows/Linux internals, OS/runtime, hardware and platform integration |

The orchestrator coordinates. The architect owns technical coherence. Specialists own bounded execution. QA and the reviewer challenge the integrated result. The user retains product direction and approval over consequential actions.

## Design principles

1. **User direction before high-impact product decisions.** Frontend and mobile ask focused questions and present concrete options before committing to major visual or interaction choices.
2. **Architecture before parallel implementation.** Establish component ownership, data flow, API schemas and state ownership before splitting dependent work.
3. **Research when facts can change.** Verify current docs, versions, pricing, model availability, SDK behavior, security advisories and licences.
4. **Inspect implementations, not just inspiration.** For comparable GitHub projects, inspect exact source files, architecture, tests, releases, licence and maintenance.
5. **End-to-end correctness.** A component working in isolation does not prove it is correctly placed or integrated.
6. **Evidence over confidence.** Tests, screenshots, traces, source links and exact reproduction steps matter. Never invent results.
7. **Smart Git hygiene.** Avoid commits for every small edit. Create useful checkpoints before risky work and commit coherent validated milestones.
8. **Honest runtime capability.** If the host cannot launch subagents or a plugin has not been runtime-tested, say so. Never simulate delegation in prose.

## Repository map

- `AGENTS.md`: shared project-wide contract.
- `agents/`: 13 detailed role definitions (orchestrator + 12 specialists).
- `skills/`: concise task playbooks; role files remain the primary authority.
- `docs/architecture/`: delegation, shared memory and quality gates.
- `docs/integrations/`: host-specific setup.
- `plugins/agent-workforce-bridge/`: optional OpenCode V2 project-memory plugin.
- `docs/research-and-evidence.md`: source and repository inspection policy.
- `templates/`: project state, architecture, contracts, decisions and issue records.
- `examples/`: sample delegated task.
- `scripts/`: PowerShell installation and validation helpers.

## OpenCode quick start (global Windows install)

The role files in `agents/` use OpenCode agent Markdown frontmatter. For a global install, copy them to:

```text
%USERPROFILE%\.config\opencode\agents\
```

Copy the shared skills to the matching global skills directory if you want them available across projects, and follow [the OpenCode integration guide](docs/integrations/opencode.md). Merge the small `default_agent` setting into your existing configuration; do not replace provider/model/plugin settings.

Start a fresh session with the orchestrator and verify that it actually launches child sessions for a substantial task. Model inheritance means the specialists use the parent session's model unless you explicitly configure otherwise.

## Use in a project

Copy `AGENTS.md`, `agents/`, `skills/`, and `templates/` into the project (or adapt them to the host's native format). Initialize the project records and fill in actual stack, constraints, component ownership, contracts, known issues and acceptance criteria before substantial implementation.

### Task brief

```text
Goal:
User-visible outcome:
In scope:
Out of scope:
Constraints:
Target platforms/devices:
Relevant files:
Acceptance criteria:
Verification required:
Decisions requiring my approval:
```


## One-shot agent installation

You can give this repository to a coding agent and ask it to install the workforce instead of manually copying files. Start with the [agent bootstrap checklist](docs/AGENT_BOOTSTRAP.md), which tells the agent to detect its host/version, choose the correct install scope, preserve existing configuration, install compatible roles and skills, configure the native integration, and run a real delegation smoke test.

Copy/paste this request into your coding agent:

```text
Install and activate the Multiagent Workflow from https://github.com/BG77789/Multiagent-Workflow in my current coding environment. Read docs/AGENT_BOOTSTRAP.md and follow it end to end. Detect my actual agent host and version, choose the correct project-local or global scope, preserve my existing configuration and work, install the compatible orchestrator/specialists/skills, and apply only the host-native setup. Then run the read-only delegation smoke test and show evidence that subagents actually ran. Do not just summarize the repo or give me manual instructions—perform the safe installation steps you can. Ask before any destructive overwrite or consequential change, and clearly report anything the host cannot support.
```

This is an agent-executed setup workflow, not a universal one-click installer: each host has different native agent, skill, permission and delegation capabilities. The agent must verify the installed host rather than pretending every feature works everywhere.

## Integrations

- [OpenCode](docs/integrations/opencode.md)
- [Claude Code](docs/integrations/claude-code.md)
- [Cursor](docs/integrations/cursor.md)
- [Codex](docs/integrations/codex.md)
- [Generic coding agents](docs/integrations/generic.md)

Portable Markdown does not create feature parity. Each host guide describes the supported adaptation pattern; verify the exact installed version before relying on runtime-specific behavior.

## OpenCode Agent Workforce Bridge

The repository includes the source for the optional OpenCode V2 Agent Workforce Bridge at [`plugins/agent-workforce-bridge/`](plugins/agent-workforce-bridge/). It injects a bounded snapshot of project-local `.workforce` records and provides four coordination tools plus a read-only Git snapshot. It does not edit application source, stage or commit changes, push, or deploy.

The plugin is shipped as a runtime-loaded TypeScript entry point. The original working bundle does not contain a `package.json` or `tsconfig.json`; OpenCode supplies the `@opencode/plugin` runtime import. No standalone package-manager or build setup is specified by the original bundle. See the [plugin README](plugins/agent-workforce-bridge/README.md) and [OpenCode integration guide](docs/integrations/opencode.md). Runtime compatibility must still be checked against the exact installed OpenCode V2 build.

## Security and privacy

Never commit API keys, provider tokens, passwords, private keys, local OpenCode configuration dumps, personal data, or production data. Use environment variables or a secret manager. Security testing must be authorized, defensive, scoped and non-destructive. Review installer scripts before running them.

## Licence

GNU Lesser General Public License v3.0. See [LICENSE](LICENSE).
