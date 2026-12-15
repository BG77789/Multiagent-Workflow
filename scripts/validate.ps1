[CmdletBinding()]
param([string]$Root = (Split-Path -Parent $PSScriptRoot))
$ErrorActionPreference = "Stop"
$required = @("README.md","AGENTS.md","agents/orchestrator.md","agents/architect.md","agents/frontend.md","agents/backend.md","agents/mobile.md","agents/ai-ml.md","agents/devops.md","agents/qa.md","agents/researcher.md","agents/code-reviewer.md","agents/rust-c-cpp.md","agents/security-auditor.md","agents/systems-engineer.md","docs/architecture/delegation-protocol.md","templates/PROJECT_STATE.md")
$missing = @()
foreach ($path in $required) { if (-not (Test-Path (Join-Path $Root $path) -PathType Leaf)) { $missing += $path } }
if ($missing.Count -gt 0) { Write-Error ("Missing required files: " + ($missing -join "; ")) }
Write-Host "Multiagent Workflow structure validation passed."
Write-Host "Checked $($required.Count) required files."
