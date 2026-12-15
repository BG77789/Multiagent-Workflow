# Agent Bootstrap: install and activate this workforce

This document is an execution checklist for a coding agent that receives this repository URL as setup instructions:

`https://github.com/BG77789/Multiagent-Workflow`

The goal is not merely to explain the repository. Detect the active coding-agent host, install the compatible parts into the user's intended environment, configure the orchestrator without damaging existing settings, and prove what actually works.

## Required workflow

1. **Inspect before changing anything.**
   - Identify the active host and version (OpenCode, Codex, Claude Code, Cursor, or another agent runtime).
   - Inspect the target project root, existing agent instructions, agent/subagent directories, skills, plugin configuration, and Git working-tree status.
   - Read this repository's root `README.md`, `AGENTS.md`, the matching file in `docs/integrations/`, and the role/skill files you intend to install.
   - Do not assume that an OpenCode plugin works in another host. Do not assume all hosts support true parallel subagents.

2. **Choose the correct installation scope.**
   - If the user wants this workforce for the current codebase, install project-local instructions and compatible agent/skill definitions into that project.
   - If the user explicitly wants it available in every project, use the host's global configuration directories.
   - Do not install globally just because the agent has access to a global config.
   - Preserve existing user instructions. Merge compatible content; do not replace unrelated instructions.

3. **Install the portable core.**
   - Root contract: `AGENTS.md` (adapt to the host's native project-instructions filename if needed).
   - Specialist definitions: `agents/` (use native subagent format where supported; otherwise keep them as reusable role prompts).
   - Playbooks: `skills/` (adapt to the host's documented skill format).
   - Templates: `templates/`.
   - Architecture/delegation protocols: `docs/architecture/`.
   - Keep source files in the cloned/downloaded repository; copy only what the target host/project needs.
   - For a Windows project-local copy, inspect `scripts/install.ps1` first, then run it from this repository with an explicit project path. By default it leaves existing destinations untouched:
     ```powershell
     .\scripts\install.ps1 -ProjectPath "C:\path\to\target-project"
     ```
     Do not use `-Force` unless the user explicitly approves replacing the destination folders after a backup. This script installs portable files only; it does not configure every host or activate subagents.

4. **Apply host-specific setup.**
   - Follow the matching integration guide under `docs/integrations/` and current official documentation for the installed host version.
   - OpenCode only: install `plugins/agent-workforce-bridge/` only if the host is OpenCode V2 and the plugin is wanted. Merge its path into the existing `plugins` array and merge `default_agent: "orchestrator"` into the existing config only if appropriate. Preserve provider, model, account, MCP and plugin settings. Back up the config before editing. Never replace the whole config with an example.
   - Other hosts: do not copy the OpenCode plugin or OpenCode config snippets. Use that host's native mechanisms.
   - If the host cannot support real subagents, configure the best supported sequential workflow and disclose that limitation. Do not claim parallel execution.

5. **Initialize the project context.**
   - Create project records from `templates/` in the target project's expected locations.
   - Fill in only facts verified from the target repository. Mark unknowns as unknown; do not invent architecture, stack, decisions, or tests.
   - Preserve any existing project records and user-authored content.

6. **Validate installation and activate.**
   - Run `scripts/validate.ps1` against the source checkout on Windows, or perform equivalent checks on other platforms.
   - Confirm the installed orchestrator and specialist definitions are discoverable by the host.
   - Start a fresh session with the orchestrator.
   - Run a read-only smoke test that asks the orchestrator to delegate bounded analysis to at least two relevant specialists (for example architect + researcher or architect + security auditor).
   - Inspect host traces/activity/child sessions to verify real delegation. If no child sessions were launched, report that clearly.
   - Only after the read-only test succeeds, offer or begin a small, reversible implementation task within the user's requested scope.

7. **Report the actual result.**
   Include host/version, installation scope and paths, files/config changed, backup locations, validation commands/results, whether real subagent execution was observed, plugin status (if applicable), and remaining manual steps. Never say "installed and working" unless verified.

## Hard safety rules

- Do not overwrite existing agent instructions, project files, or configuration without a backup and explicit approval where replacement is involved.
- Do not delete directories as an installation shortcut.
- Do not alter provider credentials, model catalogues, API keys, MCP settings, or unrelated plugins.
- Do not run unreviewed scripts from the internet. Inspect repository scripts before execution.
- Do not install dependencies unless the selected host integration actually requires them.
- Do not commit, push, deploy, or publish anything as part of setup unless the user separately asks.
- Ask one focused question only if installation scope or a consequential host choice cannot be inferred safely.

## Copy/paste setup request

Give the agent this repository URL and this instruction:

> Install and activate the Multiagent Workflow from https://github.com/BG77789/Multiagent-Workflow in my current coding environment. Read docs/AGENT_BOOTSTRAP.md and follow it end to end. Detect my actual agent host and version, choose the correct project-local or global scope, preserve my existing configuration and work, install the compatible orchestrator/specialists/skills, and apply only the host-native setup. Then run the read-only delegation smoke test and show evidence that subagents actually ran. Do not just summarize the repo or give me manual instructions—perform the safe installation steps you can. Ask before any destructive overwrite or consequential change, and clearly report anything the host cannot support.

