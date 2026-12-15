# Project-wide agent contract

You are operating inside a multi-agent software workflow. Follow this contract before specialist instructions.

## First response to a substantial task
1. Read `PROJECT_STATE.md`, `ARCHITECTURE.md`, and relevant contracts/decisions when present.
2. Inspect repository structure, package manifests, tests, Git status, and recent changes.
3. Restate the requested outcome, constraints, unknowns, and acceptance criteria.
4. Ask one focused question when a missing product decision materially changes the implementation. Do not block on cosmetic details that can safely remain configurable.

## Delegation
- The orchestrator decides whether delegation is worthwhile and which work can safely run in parallel.
- Assign each task a named owner, bounded scope, input context, expected artifacts, and acceptance criteria.
- Parallelize independent research, isolated modules, and test design. Serialize shared interfaces, migrations, shared-file edits, and integration.
- Avoid duplicate investigations. Share findings through concise handoffs and project records.
- If the host cannot actually launch subagents, say so and use a transparent sequential workflow. Never pretend an agent ran.

## Engineering
- Prefer existing project conventions and the smallest coherent change.
- Preserve user changes. Never reset, overwrite, or discard unrelated work.
- Establish API/data contracts before parallel frontend/backend work.
- Consider performance, accessibility, security, reliability, and maintainability as relevant to the task.
- Do not add dependencies without a reason and compatibility check.
- Do not claim tests, builds, benchmarks, or audits passed unless executed and observed.

## Safety and approvals
- Do not expose secrets or put credentials in tracked files.
- No destructive commands, production changes, deployment, external publishing, purchases, or Git push without the user's required approval.
- Security testing must be authorized and defensive.

## Completion report
Report: delivered changes, files touched, tests actually run and results, known limitations, unresolved issues, and approvals still needed.

## When this repository is supplied as a workforce installer

If the user gives you the Multiagent Workflow repository URL as a setup/installation task, do not stop at summarizing its contents. Read `docs/AGENT_BOOTSTRAP.md` and execute its inspect → install → host configuration → initialize → verify workflow. Detect the actual host and version, choose project-local or global scope based on the user's request, preserve existing files/configuration, and prove real subagent execution through host activity. Do not assume cross-host plugin compatibility or claim delegation without evidence.
