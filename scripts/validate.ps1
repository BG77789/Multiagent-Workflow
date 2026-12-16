[CmdletBinding()]
param([string]$Root = (Split-Path -Parent $PSScriptRoot))
$ErrorActionPreference = "Stop"

$required = @(
  "README.md","AGENTS.md",
  "agents/orchestrator.md","agents/architect.md","agents/frontend.md","agents/backend.md",
  "agents/mobile.md","agents/ai-ml.md","agents/devops.md","agents/qa.md","agents/researcher.md",
  "agents/code-reviewer.md","agents/rust-c-cpp.md","agents/security-auditor.md","agents/systems-engineer.md",
  "agents/verification-engineer.md","agents/adversarial-tester.md",
  "docs/HOW_IT_WORKS.md","docs/architecture/mathematical-correctness.md",
  "docs/architecture/adversarial-testing.md","docs/architecture/token-efficiency.md",
  "docs/architecture/delegation-protocol.md","docs/architecture/quality-gates.md",
  "schemas/task-contract.schema.json","schemas/verification-certificate.schema.json","schemas/bug-report.schema.json",
  "templates/TASK_CONTRACT.md","templates/VERIFICATION_CERTIFICATE.md","templates/BUG_REPORT.md"
)
$missing = @()
foreach ($path in $required) {
  if (-not (Test-Path (Join-Path $Root $path) -PathType Leaf)) { $missing += $path }
}
if ($missing.Count -gt 0) { Write-Error ("Missing required files: " + ($missing -join "; ")) }

$schemaFiles = @("schemas/task-contract.schema.json","schemas/verification-certificate.schema.json","schemas/bug-report.schema.json")
foreach ($path in $schemaFiles) {
  $full = Join-Path $Root $path
  try {
    $schema = Get-Content -LiteralPath $full -Raw | ConvertFrom-Json
    if ($schema.'$schema' -ne "https://json-schema.org/draft/2020-12/schema") { throw "Unexpected JSON Schema dialect." }
    if (-not $schema.'$id') { throw "Schema is missing id." }
    if ($schema.type -ne "object") { throw "Expected root schema type object." }
  } catch { Write-Error ("Invalid schema " + $path + ": " + $_.Exception.Message) }
}


# Portability checks for skill files.
$skillFiles = Get-ChildItem -LiteralPath (Join-Path $Root "skills") -Recurse -File | Where-Object { $_.Name -ieq "skill.md" }
$encodingProblems = @()
foreach ($file in $skillFiles) {
  $bytes = [System.IO.File]::ReadAllBytes($file.FullName)
  if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) { $encodingProblems += "$($file.FullName): UTF-8 BOM" }
  $text = [System.Text.Encoding]::UTF8.GetString($bytes)
  if ($text.Contains([string][char]13 + [char]10)) { $encodingProblems += "$($file.FullName): CRLF/mixed newlines; repository skills must use LF" }
}
if ($encodingProblems.Count -gt 0) { Write-Error ("Skill portability validation failed: " + ($encodingProblems -join "; ")) }

$agentIds = Get-ChildItem -LiteralPath (Join-Path $Root "agents") -File -Filter "*.md" | ForEach-Object { $_.BaseName.ToLowerInvariant() }
$skillIds = $skillFiles | ForEach-Object { $_.Directory.Name.ToLowerInvariant() }
$badIds = @($agentIds + $skillIds | Where-Object { $_ -notmatch '^[a-z0-9]+(-[a-z0-9]+)*
Write-Host ("Checked " + $required.Count + " required files and " + $schemaFiles.Count + " JSON Schema documents.")
Write-Host "Note: validates JSON syntax and basic schema metadata, not full JSON Schema conformance or runtime behavior."
 })
if ($badIds.Count -gt 0) { Write-Error ("Non-portable agent/skill IDs: " + (($badIds | Sort-Object -Unique) -join ", ")) }

$caseProblems = @()
Get-ChildItem -LiteralPath $Root -Recurse -File -Include "*.md","*.ps1","*.mjs","*.js" | ForEach-Object {
  $t = Get-Content -LiteralPath $_.FullName -Raw
  if ($t.Contains(".workforce/contracts")) { $caseProblems += "$($_.FullName): use .workforce/CONTRACTS" }
  if ($t.Contains(".workforce/decisions")) { $caseProblems += "$($_.FullName): use .workforce/DECISIONS" }
}
if ($caseProblems.Count -gt 0) { Write-Error ("Case-sensitive path validation failed: " + ($caseProblems -join "; ")) }

Write-Host "Multiagent Workflow structure, portability and schema-syntax validation passed."
Write-Host ("Checked " + $required.Count + " required files and " + $schemaFiles.Count + " JSON Schema documents.")
Write-Host "Note: validates JSON syntax and basic schema metadata, not full JSON Schema conformance or runtime behavior."
