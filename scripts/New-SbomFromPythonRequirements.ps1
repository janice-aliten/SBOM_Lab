[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$RequirementsFile,

    [Parameter(Mandatory = $true)]
    [string]$OutputFile
)

$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $projectRoot

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    throw "Python was not found in PATH. Install Python 3.10+ or add it to PATH."
}

& (Join-Path $PSScriptRoot "Install-LabTools.ps1")

$requirementsPath = (Resolve-Path $RequirementsFile).Path
$outputFullPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputFile)
$outputDirectory = Split-Path $outputFullPath -Parent

if (-not (Test-Path $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
}

Write-Host "Generating CycloneDX SBOM..."
Write-Host "    Input : $requirementsPath"
Write-Host "    Output: $outputFullPath"

python -m cyclonedx_py requirements "$requirementsPath" --of JSON --outfile "$outputFullPath"

if ($LASTEXITCODE -ne 0) {
    throw "CycloneDX SBOM generation failed with exit code $LASTEXITCODE."
}

if (-not (Test-Path $outputFullPath)) {
    throw "SBOM generation failed. Output file was not created: $outputFullPath"
}

Write-Host "SBOM generated: $outputFullPath"
