[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $projectRoot

& (Join-Path $PSScriptRoot "New-SbomFromPythonRequirements.ps1") `
    -RequirementsFile ".\samples\python\requirements-before.txt" `
    -OutputFile ".\evidence\sbom\python-before.cdx.json"

& (Join-Path $PSScriptRoot "New-SbomFromPythonRequirements.ps1") `
    -RequirementsFile ".\samples\python\requirements-after.txt" `
    -OutputFile ".\evidence\sbom\python-after.cdx.json"

Write-Host "Comparison SBOMs generated:"
Write-Host "    .\evidence\sbom\python-before.cdx.json"
Write-Host "    .\evidence\sbom\python-after.cdx.json"
Write-Host "Upload manually in the Dependency-Track UI first, then test API upload."
