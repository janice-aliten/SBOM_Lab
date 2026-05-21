[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$BomFile,

    [Parameter(Mandatory = $true)]
    [string]$ProjectName,

    [Parameter(Mandatory = $true)]
    [string]$ProjectVersion,

    [Parameter(Mandatory = $true)]
    [string]$ApiKey,

    [string]$DependencyTrackApiUrl = "http://localhost:8081"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command curl.exe -ErrorAction SilentlyContinue)) {
    throw "curl.exe was not found. It is required for multipart upload on Windows."
}

$bomFullPath = (Resolve-Path $BomFile).Path

Write-Host "Uploading SBOM to Dependency-Track..."
Write-Host "    API endpoint    : $DependencyTrackApiUrl/api/v1/bom"
Write-Host "    Project name    : $ProjectName"
Write-Host "    Project version : $ProjectVersion"
Write-Host "    BOM file        : $bomFullPath"

curl.exe --fail-with-body -X POST "$DependencyTrackApiUrl/api/v1/bom" `
    -H "X-Api-Key: $ApiKey" `
    -F "autoCreate=true" `
    -F "projectName=$ProjectName" `
    -F "projectVersion=$ProjectVersion" `
    -F "bom=@$bomFullPath"

if ($LASTEXITCODE -ne 0) {
    throw "Dependency-Track upload failed. Check API key permissions and API URL."
}

Write-Host "Upload complete."
Write-Host "    1. Open http://localhost:8080 in your browser to view the project."
Write-Host "    2. Allow time for Dependency-Track to process and analyze the BOM."
