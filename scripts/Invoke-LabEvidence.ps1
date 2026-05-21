[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $projectRoot

New-Item -ItemType Directory -Force ".\evidence\sbom" | Out-Null
New-Item -ItemType Directory -Force ".\evidence\audit" | Out-Null

& (Join-Path $PSScriptRoot "New-SbomFromPythonRequirements.ps1") `
    -RequirementsFile ".\samples\python\requirements-before.txt" `
    -OutputFile ".\evidence\sbom\python-before.cdx.json"

& (Join-Path $PSScriptRoot "New-SbomFromPythonRequirements.ps1") `
    -RequirementsFile ".\samples\python\requirements-after.txt" `
    -OutputFile ".\evidence\sbom\python-after.cdx.json"

& (Join-Path $PSScriptRoot "Invoke-PipAudit.ps1") `
    -RequirementsFile ".\samples\python\requirements-before.txt" `
    -OutputFile ".\evidence\audit\python-before-pip-audit.json"

& (Join-Path $PSScriptRoot "Invoke-PipAudit.ps1") `
    -RequirementsFile ".\samples\python\requirements-after.txt" `
    -OutputFile ".\evidence\audit\python-after-pip-audit.json"

Write-Host "Lab evidence generated:"
Write-Host "    .\evidence\sbom\python-before.cdx.json"
Write-Host "    .\evidence\sbom\python-after.cdx.json"
Write-Host "    .\evidence\audit\python-before-pip-audit.json"
Write-Host "    .\evidence\audit\python-after-pip-audit.json"
