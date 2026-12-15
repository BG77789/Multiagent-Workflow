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

## How it works

Multiagent Workflow is an **on-demand engineering process**. You give the orchestrator an outcome; it inspects the project, decides which expertise is useful, gathers evidence where facts may have changed, delegates bounded work when the host supports it, integrates the results, and checks the finished change.

It is not a background crawler, an always-running swarm, or a guarantee that every task uses all 12 specialists. It uses only the steps that make sense for the task.

For the full technical walkthrough, see [How it works](docs/HOW_IT_WORKS.md).

### The end-to-end flow

```text
Your request
    |
    v
Project intake
    |  inspect files, manifests, versions, tests, Git state and project records
    v
Plan + architecture
    |  define scope, constraints, interfaces and acceptance criteria
    v
Research when needed <----> Specialist task planning
    |                         |
    |                         v
    |                    Bounded delegation
    |                    (parallel only if independent
    |                     and supported by the host)
    |                         |
    +------------+------------+
                 v
          Integration
                 |
                 v
       Build / tests / QA
                 |
                 v
       Independent review
                 |
                 v
       Evidence-based report
```

### 1. How it finds sources

The Researcher does not treat the first search result as truth. It first turns the task into specific questions that need evidence, then selects sources based on the type of claim.

**Source discovery order**

1. Official product, framework, platform documentation and API references.
2. Standards bodies and protocol specifications.
3. Official release notes, migration guides and security advisories.
4. Maintained source repositories, implementation code, tests and CI.
5. Peer-reviewed papers and benchmark methodology when research claims require them.
6. Reputable technical analysis when primary sources do not answer the question.

Blogs, videos, forums and social posts can help reveal real-world problems, but are not treated as the only authority for consequential technical claims.

**For a changing technical fact**, the workflow checks the publication/update date, release version, platform and whether the source actually applies to the project's installed stack. For example, a guide for a newer SDK is not automatically evidence that the same API exists in the project's older SDK.

**For GitHub projects**, it looks beyond the README: relevant source files, architecture, dependencies, tests and CI, recent commits/releases, open issues, security advisories, maintenance signals, and the licence. A repository that looks similar is not assumed to solve the same problem. Code is not recommended for reuse until its licence is considered.

**How evidence is reported**

For important findings, the researcher records:
- The claim and the source URL/title.
- The source's date or release and the version/platform it covers.
- What the source demonstrates—and what it does not demonstrate.
- Confidence, caveats and unresolved questions.

It separates verified facts from inference, opinion, estimates and experiments. It does not invent benchmark results, pricing, API capabilities, compatibility or licence permissions. Findings are then applied to the actual project's constraints instead of being returned as a pile of links.

### 2. How the orchestrator chooses agents

The orchestrator first inspects the real project and reads existing project records. It identifies the outcome, stack, constraints, current changes, tests, risks and unknowns.

It then selects only the specialists relevant to the work. Each assignment gets a bounded task packet containing:
- Objective and expected outcome.
- Relevant files and project context.
- What the specialist may and may not change.
- Interfaces and dependencies that must be respected.
- Expected output, acceptance criteria and required tests.
- Risks, assumptions and stop conditions.

Independent research, isolated module work and test planning can happen in parallel. Shared-file edits, architecture decisions, schema migrations and integration are coordinated or serialized to avoid conflicting changes. Trivial tasks are not sent through an unnecessary agent chain.

### 3. What happens across the specialists

The orchestrator coordinates the work; it does not simply combine unrelated answers.

- **Architect** establishes component boundaries, data ownership and contracts before cross-layer work.
- **Researcher** verifies current documentation, implementations, compatibility, security and licences.
- **Domain specialists** work within their assigned areas (frontend, backend, mobile, AI/ML, systems, Rust/C/C++, DevOps and security).
- **QA** checks acceptance criteria, critical user journeys, regression paths and failure cases.
- **Code Reviewer** independently examines the integrated changes and challenges assumptions.

Specialists hand back changed files, decisions, commands and test results, unresolved issues and next dependencies. The orchestrator resolves conflicts using project evidence, source documentation, measured behavior and user constraints—not whichever agent sounds most confident.

### 4. Shared project context and memory

The workflow uses explicit, project-local records so that decisions do not depend only on chat history:

| Record | What it keeps |
|---|---|
| `PROJECT_STATE.md` | Goals, current status, stack, constraints, blockers and next steps |
| `ARCHITECTURE.md` | Modules, ownership, boundaries and data flow |
| `CONTRACTS/` | API, event, schema and interface agreements |
| `DECISIONS/` | Dated decisions, alternatives and rationale |
| `QUALITY_AND_ISSUES.md` | Defects, risks, owners, tests and verification state |

The optional OpenCode V2 Agent Workforce Bridge adds a `.workforce/` project store. It can inject a bounded snapshot of allowlisted project records into model requests, initialize missing records without overwriting existing ones, append structured updates to a JSONL ledger, and read a Git status/diff snapshot through OpenCode's VCS API. The Git snapshot is read-only. The bridge does not call external services or modify application source.

The bridge is optional and OpenCode-specific; it is not the shared-memory mechanism for every CLI. Other hosts use their supported project instruction and file mechanisms. Project records can become stale, so agents must verify important facts against the current codebase. Secrets and private/customer data do not belong in project memory.

### 5. Integration and quality gates

After specialist work, the orchestrator checks that interfaces and contracts agree and that the pieces work together—not merely that each isolated task looks complete.

Before delivery, the workflow applies checks proportional to risk:
- Relevant build, unit, integration, lint and type checks where available.
- QA against acceptance criteria and important regression paths.
- Independent review of the actual integrated diff.
- Defensive security review for security-sensitive changes.
- Updates to project records and handoffs.

The final report distinguishes tests that actually ran from tests that were not run, and verified behavior from assumptions or untested environments.

### 6. What runs automatically—and what does not

| Capability | How it behaves |
|---|---|
| Project inspection | Performed at task intake before substantial changes |
| Source research | Triggered when facts are current, version-sensitive or consequential |
| Agent selection | Chosen by the orchestrator for the task; not every agent is used every time |
| Parallel execution | Only for independent work and only when the host/runtime supports it |
| Shared project records | Read and updated when useful; the OpenCode bridge is optional |
| Tests and review | Run according to task risk and available project tooling |
| Continuous monitoring | Not included; no always-on crawler or background agent is implied |

**Runtime honesty matters:** Markdown role files describe responsibilities; they do not create subagent permissions or parallel execution. The installer checks the host's actual capabilities. If real child sessions cannot be launched, the workflow must disclose that and use a sequential specialist workflow rather than pretending parallel agents ran.

For the deeper rules, see [research and evidence](docs/research-and-evidence.md), the [UI and open-source app reference library](docs/REFERENCE_SOURCES.md), [delegation protocol](docs/architecture/delegation-protocol.md), [shared project memory](docs/architecture/shared-memory.md), and [quality gates](docs/architecture/quality-gates.md).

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
