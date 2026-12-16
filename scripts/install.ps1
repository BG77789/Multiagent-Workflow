[CmdletBinding()]
param([Parameter(Mandatory = $true)][string]$ProjectPath,[ValidateSet("project","global")][string]$Scope = "project",[switch]$Force)
$ErrorActionPreference = "Stop"
$sourceRoot = Split-Path -Parent $PSScriptRoot
$target = (Resolve-Path -LiteralPath $ProjectPath).Path
$workforceDir = Join-Path $target ".workforce"
$manifestPath = Join-Path $workforceDir "install-manifest.json"
$canonicalRepo = "https://github.com/Unemployedzoxy/Multiagent-Workflow"

if ($Scope -eq "project" -and $env:OPENCODE_CONFIG_DIR) {
 $globalAgents = Join-Path $env:OPENCODE_CONFIG_DIR "agents"
 if (Test-Path $globalAgents) {
  $canonicalAgentNames = @("orchestrator","architect","frontend","backend","mobile","ai-ml","devops","qa","researcher","code-reviewer","rust-c-cpp","security-auditor","systems-engineer","verification-engineer","adversarial-tester")
  $legacyAliases = @("reviewer","security","systems","rust-cpp")
  $found = @()
  foreach ($id in ($canonicalAgentNames + $legacyAliases)) {
   if (Test-Path (Join-Path $globalAgents ($id + ".md"))) { $found += $id }
  }
  if ($found.Count -gt 0) {
   throw "Existing OpenCode global workforce-like agents detected: $($found -join ', '). Refusing to install a duplicate project roster. Follow docs/AGENT_BOOTSTRAP.md to adopt/upgrade the existing scope or explicitly resolve collisions."
  }
 }
}

$sourceCommit = $null
try { $sourceCommit = (& git -C $sourceRoot rev-parse HEAD 2>$null).Trim() } catch {}
$previous = $null
if (Test-Path $manifestPath) {
 try { $previous = Get-Content $manifestPath -Raw | ConvertFrom-Json } catch { Write-Warning "Existing install manifest is unreadable; preserving it until installation succeeds." }
}
if ($previous -and $sourceCommit -and $previous.source_commit -eq $sourceCommit -and -not $Force) {
 Write-Host "Workforce source commit is already installed: $sourceCommit"
 Write-Host "Run scripts/validate.ps1 to validate the existing installation."
 exit 0
}

$items = @("AGENTS.md","agents","skills","templates","schemas","docs/architecture")
$installed = @()
foreach ($item in $items) {
 $source = Join-Path $sourceRoot $item
 $destination = Join-Path $target $item
 if (-not (Test-Path $source)) { Write-Warning "Source not found, skipping: $item"; continue }
 if (Test-Path $destination) {
  if (-not $Force) {
   Write-Warning "Destination exists; preserving local content: $destination. Use the agent bootstrap's merge-aware update flow, or -Force only after reviewing local changes."
   continue
  }
  Remove-Item -LiteralPath $destination -Recurse -Force
 }
 $parent = Split-Path -Parent $destination
 if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
 Copy-Item -LiteralPath $source -Destination $destination -Recurse -Force
 $installed += $item
 Write-Host "Installed $item"
}

if (-not (Test-Path $workforceDir)) { New-Item -ItemType Directory -Path $workforceDir -Force | Out-Null }
$manifest = [ordered]@{
 schema_version = 1
 source_repository = $canonicalRepo
 source_commit = $sourceCommit
 installed_at_utc = (Get-Date).ToUniversalTime().ToString("o")
 scope = $Scope
 installer = "scripts/install.ps1"
 managed_components = $installed
}
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $manifestPath -Encoding UTF8
Write-Host "Install manifest: $manifestPath"
Write-Host "Portable files processed. Review host-specific setup before enabling agents."
