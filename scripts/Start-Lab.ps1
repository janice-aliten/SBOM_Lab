[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $projectRoot

if (-not (Test-Path ".\.env")) {
    Write-Host "No .env file found. Creating .env from .env.example."
    Copy-Item ".\.env.example" ".\.env"
}

Write-Host "Starting Dependency-Track lab stack..."
docker compose up -d

Write-Host "Checking service readiness..."
& (Join-Path $PSScriptRoot "Check-DependencyTrack.ps1")

Write-Host "Lab started."
Write-Host "    UI:  http://localhost:8080"
Write-Host "    API: http://localhost:8081"
