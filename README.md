# Multiagent Workflow

A portable, quality-first multi-agent workflow for serious software projects.

Multiagent Workflow organizes coding work around one orchestrator, specialist agents, explicit contracts, shared project records, and independent verification. It is designed to work with coding agents rather than replace their underlying tools.

> **Status:** Architecture and portable prompts are published. Runtime adapters and installation scripts must be validated against the exact versions of each host application before being treated as production-ready.

## What this gives you

- **One orchestrator** that clarifies the task, plans work, delegates, integrates, and reports.
- **12 specialists** covering architecture, frontend, backend, mobile, AI/ML, DevOps, QA, research, code review, Rust/C/C++, security, and systems engineering.
- **Controlled delegation**: parallelize independent work, serialize shared-file or dependency-sensitive work, and avoid spawning agents for trivial tasks.
- **Shared project memory** in ordinary Markdown files that can be read by any coding assistant.
- **Quality gates** for tests, security, performance, accessibility, integration, and evidence-based review.
- **Portable integration guides** for OpenCode, Claude Code, Cursor, Codex, and generic agentic IDEs.

## Architecture

```text
                         USER
                           |
                           v
                    ORCHESTRATOR
             clarify / plan / delegate / integrate
                           |
           +---------------+----------------+
           |               |                |
           v               v                v
       ARCHITECT        SPECIALISTS       RESEARCH
     system design    domain execution   current facts
           |               |                |
           +---------------+----------------+
                           |
                           v
                    SHARED PROJECT
                      RECORDS
        PROJECT_STATE / ARCHITECTURE / CONTRACTS
             DECISIONS / QUALITY_AND_ISSUES
                           |
                           v
                 QA + INDEPENDENT REVIEW
                           |
                           v
                   VERIFIED DELIVERY
```

The orchestrator owns coordination. The architect owns technical coherence. Specialists own domain execution. QA and the reviewer challenge the result independently. The user retains product authority and approval over consequential actions.

## Specialist roster

| Agent | Primary responsibility |
|---|---|
| Orchestrator | Task framing, delegation, integration, user communication |
| Architect | Boundaries, data ownership, contracts, system-wide decisions |
| Frontend | UI implementation, responsive behavior, accessibility, visual QA |
| Backend | APIs, persistence, auth, business logic, reliability |
| Mobile | Native platform behavior, lifecycle, offline, battery, performance |
| AI/ML | Model selection, data pipelines, evaluation, inference and cost |
| DevOps | Build, CI, packaging, release and operational reliability |
| QA | Test strategy, reproduction, regression and acceptance evidence |
| Researcher | Current documentation, alternatives, feasibility and citations |
| Code Reviewer | Independent diff review, correctness and maintainability |
| Rust/C/C++ | Systems-language implementation, ABI/toolchain/dependency concerns |
| Security Auditor | Defensive threat analysis, safe validation and remediation |
| Systems Engineer | OS, runtime, hardware, networking and platform internals |

## Repository map

- `AGENTS.md` — project-wide operating contract for coding agents.
- `agents/` — specialist role definitions.
- `skills/` — reusable task playbooks.
- `docs/architecture/` — delegation, shared memory, handoffs and quality gates.
- `docs/integrations/` — host-specific setup guidance.
- `templates/` — copyable project records.
- `examples/` — sample workflows.
- `scripts/` — validation and installation helpers.

## Quick start

1. Copy `AGENTS.md`, `agents/`, `skills/`, and `templates/` into your project (or adapt their content to your host's conventions).
2. Read `docs/architecture/delegation-protocol.md` and choose which agent runtime will execute subagents.
3. Copy the templates into your project root:
   - `PROJECT_STATE.md`
   - `ARCHITECTURE.md`
   - `QUALITY_AND_ISSUES.md`
   - `CONTRACTS/`
   - `DECISIONS/`
4. Fill in the project state and constraints before delegating substantial work.
5. Configure the host application using the relevant guide in `docs/integrations/`.
6. Ask the orchestrator to plan the task, identify parallel work, and name the verification evidence required.

### Minimal task brief

```text
Goal:
User-visible outcome:
In scope:
Out of scope:
Constraints:
Relevant files:
Acceptance criteria:
Verification required:
Approval needed before:
```

## Core operating rules

1. Read the existing repository before proposing architecture or editing files.
2. Preserve user changes. Inspect Git status and diffs before risky work.
3. Ask the user for missing product or visual decisions that materially affect the result; do not silently invent them.
4. Delegate only when work is substantial and separable. State each subtask's inputs, outputs, ownership, and acceptance criteria.
5. Do not let agents concurrently edit the same files unless the host supports safe isolated worktrees or an explicit merge plan.
6. Record durable decisions and cross-agent handoffs in shared files; do not assume agents share hidden context.
7. Test the integrated result, not only each specialist's local contribution.
8. QA and code review must inspect actual behavior and diffs. Never claim a test passed unless it was run and its result is known.
9. Do not commit, push, deploy, delete data, spend money, or change production systems without the user's required approval.
10. Report incomplete, blocked, and unverified work plainly.

## Integrations

- [OpenCode](docs/integrations/opencode.md)
- [Claude Code](docs/integrations/claude-code.md)
- [Cursor](docs/integrations/cursor.md)
- [Codex](docs/integrations/codex.md)
- [Generic coding agents](docs/integrations/generic.md)

These are setup patterns, not a claim that every host supports identical subagent semantics. Consult each host's current documentation before relying on a specific runtime feature.

## Security and privacy

- Never place API keys, access tokens, passwords, private keys, personal data, or local configuration dumps in project records or commits.
- Use environment variables or the host's secret manager for credentials.
- Security work is defensive and authorized only. Do not test third-party systems without permission.
- Review generated scripts before running them, especially those that install software or modify shell configuration.

## License

This project is licensed under the GNU Lesser General Public License v3.0. See [LICENSE](LICENSE).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Improvements should preserve portability, make runtime assumptions explicit, and include evidence for claims about compatibility or testing.
