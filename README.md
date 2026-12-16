# Multiagent Workflow

**A verification-first, token-efficient engineering workforce for coding agents.**

Multiagent Workflow coordinates specialist agents to research, plan, implement, challenge, verify and document software changes. An agent may propose a change, but cannot mark it accepted until required independent checks produce inspectable evidence.

- **MCA — Mathematical Correctness Architecture:** explicit task contracts, preconditions, postconditions, invariants, legal state transitions and scoped verification evidence.
- **AURA — Adaptive Uncertainty & Reliability Assessment:** property-based testing, fuzzing, mutation testing, state-machine exploration, differential/metamorphic testing, safe fault injection and regression learning.
- **Token-efficient orchestration:** deterministic tools before model calls, bounded context, minimal diffs, targeted delegation and evidence-first handoffs.
- **Reference-first product & game design:** agents can research current products plus maintained implementation references, extract useful principles, and synthesize an original direction instead of blindly generating template UI.
- **Mobile-game workflow:** the Mobile specialist now covers core loops, puzzle/content architecture, touch-first UX, broad-age accessibility, progression/economies, ads/IAP boundaries, save systems, performance and store/device constraints.
- **Update-aware installation:** rerunning the setup prompt detects an existing workforce, compares its recorded upstream commit with current `main`, validates when current, and safely updates when newer rather than installing a duplicate.

This is an engineering process, not a promise of zero defects, a theorem prover or an always-running service. Formal guarantees apply only to explicitly specified properties and trusted verification tools. The optional OpenCode bridge currently provides project memory and read-only Git snapshots; it is not the MCA/AURA execution engine.

**`main` is the canonical, unified version of this project.** It contains the MCA/AURA multi-agent workflow and the UI, interaction, motion, and open-source application reference library. Agents should use this repository's `main` branch as their starting point—not depend on separate feature or reference branches.

## Quick start

Open your coding agent in the target project and use the matching prompt. Project-local installation is the default.

### OpenCode
~~~text
Install or update https://github.com/Unemployedzoxy/Multiagent-Workflow for this project. If an installation already exists, compare its recorded upstream version with current main and update it safely instead of creating a duplicate. Follow docs/AGENT_BOOTSTRAP.md and docs/integrations/opencode.md. Detect my exact OpenCode V2 version, install the orchestrator, all compatible specialist agents and skills, and the optional Agent Workforce Bridge only if compatible. Preserve my existing opencode.json, providers, models, credentials, MCP servers and unrelated plugins. Initialize project records, validate MCA/AURA schemas, then run a read-only delegation smoke test and show actual child-session evidence. Do the setup, not just a tutorial, and report unverified capabilities.
~~~

### Codex
~~~text
Set up https://github.com/Unemployedzoxy/Multiagent-Workflow in this project. Read docs/AGENT_BOOTSTRAP.md and docs/integrations/codex.md. Adapt the portable orchestrator, specialist roles, contracts and skills to this installed Codex version. Preserve existing instructions and configuration. Initialize project state and verify real delegation if supported; otherwise use the sequential fallback. Validate MCA/AURA schemas and report exact evidence and limitations.
~~~

### Claude Code
~~~text
Install https://github.com/Unemployedzoxy/Multiagent-Workflow into this project. Follow docs/AGENT_BOOTSTRAP.md and docs/integrations/claude-code.md. Adapt the orchestrator, specialist roles, MCA/AURA workflow and skills to this Claude Code version. Merge with existing project instructions without overwriting them. Initialize project records, verify available subagents and run a read-only smoke test if supported. Report evidence and unsupported features honestly.
~~~

### Cursor
~~~text
Set up https://github.com/Unemployedzoxy/Multiagent-Workflow in this project. Follow docs/AGENT_BOOTSTRAP.md and docs/integrations/cursor.md. Detect this Cursor version's actual rules, agent and skill capabilities. Install compatible instructions and roles, preserving existing rules and settings. Initialize project context, validate MCA/AURA schemas and verify actual delegation if supported. Use a transparent sequential fallback otherwise.
~~~

### Any other coding agent
~~~text
Install and activate https://github.com/Unemployedzoxy/Multiagent-Workflow. Read docs/AGENT_BOOTSTRAP.md and docs/integrations/generic.md. Detect the host and version, install only supported instructions and native agent/skill formats, preserve existing files and settings, initialize project records, validate schemas and prove real delegation if supported. Do not claim unsupported capabilities.
~~~

For global installation, explicitly request it. Never replace existing instructions or configuration just to make installation easier.

## Operating model

~~~text
User outcome
  -> project intake + bounded context
  -> formal task contract (MCA)
  -> architecture + bounded delegation
  -> scoped implementation
  -> deterministic checks
  -> adversarial challenge campaign (AURA)
  -> blind investigation + independent review
  -> fix + regression test + retest
  -> evidence certificate + honest report
       | failed/inconclusive -> investigate or escalate
~~~

### MCA — Mathematical Correctness Architecture

MCA makes expected behavior explicit before implementation. Tasks define observable requirements, assumptions, preconditions, postconditions, invariants, interfaces, state transitions and acceptance evidence. Formal methods may include Hoare-style reasoning, model checking, SMT solving, refinement types or proof assistants—but a formal-proof claim requires an actual tool-checked proof artifact.

Read [MCA architecture](docs/architecture/mathematical-correctness.md).

### AURA — adversarial testing

AURA actively searches for counterexamples to specified behavior. It uses generated inputs, property tests, fuzzing, mutation analysis, state-machine sequences, differential/metamorphic tests and isolated fault injection. Random campaigns record seeds and minimal reproductions. Mutations run only in disposable worktrees/copies/fixtures; never in the active user tree or production.

A surviving mutant is a test-strength signal, not automatically a product defect. Confirmed defects become regression tests. AURA rewards unique, reproducible findings—not raw bug counts.

Read [AURA architecture](docs/architecture/adversarial-testing.md).

### Token-efficient engineering

Use deterministic tools for predictable checks and reserve model reasoning for ambiguity, architecture, unexplained failures and high-risk decisions. Agents receive relevant files and concise evidence, not repeated repository dumps. Delegation is conditional and bounded. Never skip required verification merely to save tokens.

Read [token-efficiency policy](docs/architecture/token-efficiency.md).

## Workforce

One orchestrator coordinates 14 specialists. Not every task needs every specialist.

| Specialist | Responsibility |
|---|---|
| Architect | Boundaries, ownership, interfaces and system coherence |
| Frontend | UI implementation, accessibility and visual validation |
| Backend | APIs, domain logic, persistence and reliability |
| Mobile | Android/iOS apps and games: lifecycle, touch UX, game loops, content systems, accessibility, monetization, performance and device compatibility |
| AI/ML | Models, inference, retrieval, evaluation, privacy and cost |
| DevOps | Reproducible builds, CI, packaging, release and recovery |
| QA | Risk-based testing, reproducible defects and regression |
| Researcher | Primary sources, comparable implementations, standards and licences |
| Code Reviewer | Independent diff, requirement, security and maintainability review |
| Rust/C/C++ | Native systems, memory safety, ABI and toolchains |
| Security Auditor | Authorized threat modeling and defensive validation |
| Systems Engineer | OS/runtime, hardware and platform integration |
| Verification Engineer | Contracts, invariants, schemas and evidence |
| Adversarial Tester | Mutation, fuzz, property, state-machine and fault-injection campaigns |

## Mobile game development

The workforce can also act as a reference-driven mobile game team rather than treating a game as an ordinary app with animations. The Mobile specialist works with the Researcher, Frontend, Architect, QA and verification roles to take a game from concept to a testable implementation.

For game tasks it can:

- research current successful games for mechanics, pacing and UX while using maintained open-source/official samples for implementation evidence;
- synthesize several references into an original visual/mechanical direction instead of cloning one game;
- reject generic template/"AI slop" output such as arbitrary gradients, inconsistent assets, currency clutter and mechanics added only because they are easy to generate;
- define the smallest playable core loop before expanding scope;
- design data-driven level/content schemas so hundreds or thousands of puzzles/stages do not become duplicated code;
- handle story-puzzle structures where reusable puzzle engines are separated from books, pages, rewards, localization and illustrations;
- design for touch, readable typography, forgiving input and broad-age accessibility;
- model soft currency, hints, rewarded ads, interstitial boundaries and purchases without intentionally making the base game frustrating;
- validate lifecycle, save/resume, interruptions, low-memory behavior, frame pacing, package size and representative device performance.

Game references live in [`docs/REFERENCE_SOURCES.md`](docs/REFERENCE_SOURCES.md). The workflow intentionally does **not** keep a frozen list of "popular games": agents should re-check current products when starting or refreshing a project because store trends change.

## Install once, rerun to update

The setup workflow is idempotent and collision-aware. Before installing, it inventories global and project agent/skill scopes so an existing canonical workforce is upgraded rather than silently duplicated. After installation, the workforce records source provenance in `.workforce/install-manifest.json`. Giving the setup prompt again should inspect the existing installation, fetch current `main`, compare the recorded source commit and then:

1. **same commit:** validate the existing installation instead of reinstalling;
2. **newer upstream:** update workforce-managed components while preserving user-owned configuration and unrelated files;
3. **existing global/legacy workforce:** adopt or upgrade that canonical scope and reconcile known aliases instead of creating a second full roster;
4. **locally modified managed files:** merge safely or report a conflict instead of silently discarding edits;
5. **older pre-manifest install:** inspect and adopt it, then write the manifest after a successful update;
6. **repository rename/redirect:** record the canonical repository and avoid creating a duplicate installation.

This does not authorize destructive replacement. Existing OpenCode providers, models, credentials, MCP servers, unrelated plugins and project work remain protected by the bootstrap safeguards.

## Evidence and acceptance

Significant changes receive a verification record tied to an exact commit/artifact digest. It records checks, tools, versions, results, evidence and limitations. A certificate is scoped evidence, not a universal guarantee that no defects exist.

Passed, failed, blocked, skipped, not-run and inconclusive are distinct states. Missing evidence is not a pass. See [quality gates](docs/architecture/quality-gates.md), [certificate template](templates/VERIFICATION_CERTIFICATE.md) and [bug report template](templates/BUG_REPORT.md).

## UI & open-source reference library

The repository includes a dedicated catalogue for UI components, interaction patterns, motion, visual effects, icons, 3D references, and complete open-source applications.

- **[Open the UI and open-source reference catalogue](docs/REFERENCE_SOURCES.md)** — the central index of all supplied design and app references.
- **[Research and evidence policy](docs/research-and-evidence.md)** — source quality, evidence standards, and research practices.

When a task involves interface design or implementation, agents should consult `docs/REFERENCE_SOURCES.md`, choose sources relevant to the actual framework/platform, inspect the original implementation, and check accessibility, performance, dependencies, and licensing before reuse. For non-UI work, consult the catalogue only when it is relevant.

These links are discovery starting points—not approved dependencies or blanket permission to copy code, assets, models, or designs. Verify the exact source and licence before reuse.

## Repository map

- AGENTS.md — shared agent contract.
- agents/ — orchestrator and 14 specialist roles.
- docs/architecture/ — MCA, AURA, token efficiency, delegation, memory and quality gates.
- docs/integrations/ — host-specific setup.
- docs/AGENT_BOOTSTRAP.md — inspect/install/initialize/verify procedure.
- schemas/ — JSON Schemas for task contracts, bug reports and certificates.
- templates/ — project state, task contract, bug report and certificate templates.
- scripts/ — PowerShell structure/schema validation and installation helpers.
- plugins/agent-workforce-bridge/ — optional OpenCode V2 memory bridge.
- skills/ — reusable specialist playbooks.

## Capability honesty and safety

Markdown cannot create unavailable subagents, permissions, worktrees, hooks, proof engines or background workers. Detect host capabilities; disclose sequential fallback. The OpenCode bridge is memory/read-only Git context only, not an MCA verifier or AURA test runner.

Preserve user changes and configuration. Never alter credentials/providers/models/MCP settings during setup. Run mutations only in isolated disposable environments. Ask before destructive, costly, external, security or load testing. Do not push, deploy, publish or claim tests/proofs/agent runs that were not observed.

## Licence

GNU Lesser General Public License v3.0. See LICENSE.
