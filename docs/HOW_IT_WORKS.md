# How Multiagent Workflow works

This guide describes the intended operating process and the concrete capabilities in this repository. Host-specific behavior still depends on the coding CLI and its installed version.

## Operating model

The system is an on-demand workflow, not an always-running service. A user request activates the primary orchestrator. The orchestrator inspects the project, determines which steps are needed, delegates bounded tasks where supported, integrates results and reports evidence.

A typical lifecycle is:

1. **Intake:** inspect the repository, manifests, toolchain, tests, Git status/diff and existing project records.
2. **Plan:** clarify the requested outcome, constraints, unknowns and acceptance criteria.
3. **Architecture:** define module ownership, interfaces and data flow before parallel cross-layer work.
4. **Research:** retrieve current evidence when a decision depends on changing or consequential facts.
5. **Delegate:** assign relevant specialists explicit scopes and handoff requirements.
6. **Execute:** perform independent work in parallel only when the host supports genuine subagent sessions; otherwise work sequentially.
7. **Integrate:** reconcile outputs and verify contracts across components.
8. **Validate:** run relevant builds, tests, QA and independent review.
9. **Record and report:** update durable project records and distinguish observed results from assumptions.

## Source discovery and verification

The Researcher converts a broad question into concrete claims requiring evidence. It chooses sources by claim type, preferring:

1. Official product/framework/platform documentation and API references.
2. Standards bodies and protocol specifications.
3. Release notes, migration guides and security advisories.
4. Maintained repositories, implementation code, tests and CI.
5. Peer-reviewed papers and benchmark methodology where relevant.
6. Reputable technical analysis when primary sources are insufficient.

Community sources may reveal practical issues, but should not be the sole support for consequential claims.

For version-sensitive facts, the researcher checks publication/update dates, exact release and platform applicability. For implementation questions, it inspects source and tests rather than inferring behavior from marketing copy or a README.

For candidate repositories, it checks relevant source files, architecture, dependency direction, tests/CI, release and commit recency, issues, security advisories, dependency health and licence. Visual similarity alone is not proof of functional equivalence. Licence compatibility must be considered before recommending reuse.

Important findings should state the claim, source title/URL, date or release, applicable version/platform, what the evidence proves and does not prove, confidence and remaining uncertainty. Facts, inferences, opinions, estimates and experimental results must remain distinct. The researcher should cross-check consequential claims when possible and never fabricate benchmarks, prices, API features, licence terms or repository behavior.

Research is not a link dump: findings are evaluated against the project's actual stack, devices, users, budget, performance, privacy and security constraints. Weak or irrelevant options should be rejected with reasons.

## Specialized UI and application references

The project also maintains a curated-by-submission catalogue of UI/component, motion, graphics, icon, 3D, and open-source application references in [REFERENCE_SOURCES.md](REFERENCE_SOURCES.md). These are discovery sources for design and implementation research—not replacements for official framework documentation and not automatically approved dependencies.

When a task involves interface design or a platform-specific app, the Researcher should search this catalogue for relevant examples, then inspect the exact component or repository revision. It should verify framework fit, APIs, dependencies, accessibility, performance, maintenance, and licence/asset terms. For open-source apps, inspect the actual source tree, build configuration, tests/CI, release history, privacy behavior, and licence before recommending any reuse.

The catalogue records the seven supplied application repositories and the UI/visual sources supplied by the maintainer. GitHub-reported language/licence metadata is explicitly marked as a point-in-time hint; the current licence files and third-party asset/dependency terms must be checked again before copying or shipping anything. A screenshot, showcase page, README, or repository badge alone is not proof of production readiness.

## Delegation and coordination

The orchestrator delegates when work spans meaningful domains, independent research or test design can proceed concurrently, isolated modules can use stable contracts, or independent review adds value. It avoids delegation for trivial edits or tasks whose dependencies are not understood.

Each task packet includes:
- Objective and user-visible outcome.
- Relevant project state and source files.
- In-scope and out-of-scope work.
- Named owner and files/modules they may change.
- Interfaces, contracts and dependencies.
- Acceptance criteria and required tests.
- Risks, assumptions and stop conditions.

Parallel work is suitable for independent research, isolated modules and review/test planning. Architecture decisions, shared contracts, schema migrations and integration are serialized or assigned a clear owner. Specialists return changed files, decisions, test commands/results, unresolved issues and the next dependency.

The orchestrator verifies actual child-session/tool traces before claiming delegation. If the host cannot launch subagents or permissions are missing, the workflow reports the limitation and proceeds sequentially.

## Specialist responsibilities

- **Architect:** technical coherence, boundaries, data ownership and cross-layer contracts.
- **Frontend / Backend / Mobile:** implementation within their respective application domains.
- **AI/ML:** model/provider research, inference, retrieval, evaluation, privacy and cost.
- **DevOps:** reproducible builds, CI/CD and release engineering.
- **QA:** risk-based validation, reproducible defects and retesting.
- **Researcher:** current sources, comparable repositories, standards and licences.
- **Code Reviewer:** independent review of requirements, architecture, security and diffs.
- **Rust/C/C++:** native systems, memory safety, ABI and toolchain compatibility.
- **Security Auditor:** defensive threat modeling, validation and remediation.
- **Systems Engineer:** OS/runtime internals, hardware and platform integration.

The orchestrator remains accountable for task sequencing, integration, user decisions and the final report. The user retains authority over product direction and consequential approvals.

## Project memory

The portable workflow uses explicit project records rather than treating hidden model memory as project truth:

- `PROJECT_STATE.md`: goals, status, stack, constraints, completed/partial work and blockers.
- `ARCHITECTURE.md`: component ownership, boundaries, data flow and runtime model.
- `CONTRACTS/`: API schemas, event formats, shared types and state ownership.
- `DECISIONS/`: accepted/rejected alternatives and rationale.
- `QUALITY_AND_ISSUES.md`: defects, severity, owners, evidence and verification state.

Read records before acting and update them when status or decisions materially change. Keep facts separate from assumptions. Do not store secrets, credentials or personal/customer data. If records conflict with code, inspect evidence and raise the discrepancy instead of silently rewriting history.

### Optional OpenCode V2 bridge

The repository includes an optional OpenCode-specific TypeScript plugin. Its documented behavior includes:

- Injecting a bounded snapshot of project-local `.workforce/` records into model requests.
- Creating missing project records without overwriting existing records.
- Reading fixed allowlisted records and bounded recent ledger entries.
- Appending structured decisions, handoffs, issues, verifications, risks, statuses and checkpoint recommendations to an append-only JSONL ledger.
- Reading repository metadata, working-tree status and diff through OpenCode's VCS API.

Its registered tools are `workforce_initialize_project`, `workforce_read_project_state`, `workforce_record_update` and `workforce_git_snapshot`.

The bridge is not a universal plugin and must not be copied into other CLIs. Its Git snapshot is read-only; it does not stage, commit, reset, clean, branch, push, deploy, modify application source or call external services. Context injection is bounded, and credential redaction is not comprehensive. Never put secrets or private/customer data in records. Compatibility must be tested in the exact OpenCode V2 release; a syntax/transpile check alone is not runtime proof.

## Integration and quality gates

The orchestrator reconciles specialist output against shared contracts and reviews end-to-end data flow. Before delivery, checks should be proportional to risk:

- Requirements, constraints and acceptance criteria are understood.
- Existing user changes and Git state are preserved.
- Specialist handoffs contain files changed and test evidence.
- Contracts match across providers and consumers.
- Relevant builds, unit/integration tests, lint and type checks actually run.
- QA exercises critical journeys and failure/regression paths.
- A reviewer inspects the integrated diff independently.
- Security-sensitive changes receive defensive review.
- Project records and handoffs reflect observed behavior.

A green unit test, code written, or an agent's claim is not by itself proof that the feature works. The final report identifies what ran, results, known risks, and unverified environments.

## Boundaries and non-goals

- No always-on web crawler or continuously running agent swarm is implied.
- Research occurs when a task requires current or consequential evidence.
- Not all 12 specialists are invoked for every request.
- Parallel execution is conditional on host support, permissions and model/tool availability.
- A Markdown role definition cannot create a runtime feature the host does not expose.
- No deployment, publishing, destructive action, or Git push should occur without user approval.
- Existing user files, configuration, credentials, provider/model definitions and MCP settings must be protected.

## Related documents

- [Research and evidence policy](research-and-evidence.md)
- [Delegation protocol](architecture/delegation-protocol.md)
- [Shared project memory](architecture/shared-memory.md)
- [Quality gates](architecture/quality-gates.md)
- [Architecture overview](architecture/overview.md)
