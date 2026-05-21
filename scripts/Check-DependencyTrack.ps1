[CmdletBinding()]
param(
    [string]$ApiUrl = "http://localhost:8081",
    [string]$UiUrl = "http://localhost:8080",
    [int]$TimeoutSeconds = 180
)

$ErrorActionPreference = "Stop"
$deadline = (Get-Date).AddSeconds($TimeoutSeconds)
$apiReady = $false

Write-Host "Waiting for Dependency-Track API: $ApiUrl"

while ((Get-Date) -lt $deadline) {
    try {
        $response = Invoke-WebRequest -Uri "$ApiUrl/api/version" -UseBasicParsing -TimeoutSec 5
        if ($response.StatusCode -ge 200 -and $response.StatusCode -lt 300) {
            $apiReady = $true
            break
        }
    }
    catch {
        Start-Sleep -Seconds 5
    }
}

if (-not $apiReady) {
    Write-Warning "Dependency-Track API did not become ready within $TimeoutSeconds seconds."
    Write-Host "Run this for diagnostics: docker compose logs apiserver --tail 100"
    exit 1
}

Write-Host "API ready: $ApiUrl"

try {
    $health = Invoke-WebRequest -Uri "$ApiUrl/health" -UseBasicParsing -TimeoutSec 10
    Write-Host "API health endpoint reachable: $($health.StatusCode)"
}
catch {
    Write-Warning "API version endpoint is ready, but /health check failed."
}

try {
    $uiResponse = Invoke-WebRequest -Uri $UiUrl -UseBasicParsing -TimeoutSec 10
    if ($uiResponse.StatusCode -ge 200 -and $uiResponse.StatusCode -lt 400) {
        Write-Host "UI reachable: $UiUrl"
    }
    else {
        Write-Warning "UI returned HTTP status $($uiResponse.StatusCode)."
    }
}
catch {
    Write-Warning "UI check failed. The frontend may still be starting. Open $UiUrl manually after a minute."
}
