[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $projectRoot

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    throw "Python was not found in PATH. Install Python 3.10+ or add it to PATH."
}

Write-Host "Installing lab Python tooling from requirements-tools.txt..."
python -m pip install --quiet --no-cache-dir -r ".\requirements-tools.txt"

Write-Host "Installed tool versions:"
python -m cyclonedx_py --version
python -m pip_audit --version
