[CmdletBinding()]
param([Parameter(Mandatory = $true)][string]$ProjectPath,[switch]$Force)
$ErrorActionPreference = "Stop"
$sourceRoot = Split-Path -Parent $PSScriptRoot
$target = (Resolve-Path -LiteralPath $ProjectPath).Path
$items = @("AGENTS.md","agents","skills","templates","schemas","docs/architecture")
foreach ($item in $items) {
 $source = Join-Path $sourceRoot $item
 $destination = Join-Path $target $item
 if (-not (Test-Path $source)) { Write-Warning "Source not found, skipping: $item"; continue }
 if (Test-Path $destination) {
  if (-not $Force) { Write-Warning "Destination exists; leaving untouched: $destination (use -Force to replace)"; continue }
  Remove-Item -LiteralPath $destination -Recurse -Force
 }
 $parent = Split-Path -Parent $destination
 if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
 Copy-Item -LiteralPath $source -Destination $destination -Recurse -Force
 Write-Host "Installed $item"
}
Write-Host "Portable files copied. Review host-specific setup before enabling agents."
