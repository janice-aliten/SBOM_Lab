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

Write-Host "Running pip-audit..."
Write-Host "    Input : $requirementsPath"
Write-Host "    Output: $outputFullPath"

python -m pip_audit -r "$requirementsPath" --no-deps --format json --output "$outputFullPath" --progress-spinner off
$exitCode = $LASTEXITCODE

if (-not (Test-Path $outputFullPath)) {
    throw "pip-audit did not create output file: $outputFullPath"
}

if ($exitCode -eq 0) {
    Write-Host "pip-audit completed: no known vulnerabilities detected."
}
elseif ($exitCode -eq 1) {
    Write-Warning "pip-audit completed: known vulnerabilities were detected. Review the JSON output for details."
}
else {
    throw "pip-audit failed with unexpected exit code $exitCode."
}

Write-Host "pip-audit output written: $outputFullPath"
