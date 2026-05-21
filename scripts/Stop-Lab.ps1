[CmdletBinding()]
param(
    [switch]$Reset
)

$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $projectRoot

if ($Reset) {
    Write-Warning "This will stop containers and delete the local Dependency-Track database volume."
    $confirmation = Read-Host "Type RESET to continue"
    if ($confirmation -ne "RESET") {
        Write-Host "Reset cancelled."
        exit 0
    }
    docker compose down -v
    Write-Host "Lab stopped and local database volume removed."
}
else {
    docker compose down
    Write-Host "Lab stopped. Local database volume retained."
}
