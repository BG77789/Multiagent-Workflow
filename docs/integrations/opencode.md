# OpenCode integration

OpenCode supports project-level agent configuration and subagent workflows, but exact configuration fields and tool behavior can change by release. Check the official documentation for your installed version before copying configuration.

## Suggested mapping
- Put project-wide guidance in `AGENTS.md`.
- Adapt each file in `agents/` into the host's agent definition format.
- Map orchestrator delegation to OpenCode's native subagent/task mechanism.
- Map reusable playbooks in `skills/` to the host's skill mechanism if enabled.
- Keep project records in the repository so all agents can read the same source of truth.

## Setup
1. Verify your OpenCode version and read its current agent, permission, task, and plugin documentation.
2. Copy `AGENTS.md` and project records into the repository root.
3. Create host-native agent definitions from the Markdown role files, preserving each role's mission and boundaries.
4. Configure the orchestrator with permission to invoke the required subagent tools; keep destructive and external actions approval-gated.
5. Run a small test task and inspect actual agent/tool activity to confirm delegation is real.
6. Add optional plugins only after reviewing their source and permissions.

This repository does not ship an asserted runtime-tested OpenCode plugin. The portable workflow is usable without one.
