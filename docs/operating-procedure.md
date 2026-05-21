# Operating Procedure

## 1. Prepare environment

```powershell
Copy-Item .env.example .env
```

Review `.env` and keep it local.

## 2. Start services

```powershell
.\scripts\Start-Lab.ps1
```

Validate:

```powershell
docker compose ps
.\scripts\Check-DependencyTrack.ps1
```

Open:

```text
http://localhost:8080
```

## 3. Generate evidence

```powershell
.\scripts\Invoke-LabEvidence.ps1
```

This generates SBOM and pip-audit JSON output under `evidence/`.

## 4. Manual Dependency-Track upload

Create project/version records manually in the UI before testing API upload. Suggested project:

| Field | Value |
|---|---|
| Project name | python-requirements-lab |
| Version 1 | before |
| Version 2 | after |

Upload:

```text
evidence/sbom/python-before.cdx.json
evidence/sbom/python-after.cdx.json
```

## 5. Review findings

Use both sources:

| Source | Purpose |
|---|---|
| Dependency-Track | SBOM import, components, project tracking |
| pip-audit JSON | Python vulnerability evidence |

Record review decisions using:

```text
docs/vulnerability-review-template.md
```

## 6. API upload after manual validation

Create a Dependency-Track API key with BOM upload permission, then run:

```powershell
.\scripts\Publish-SbomToDependencyTrack.ps1 `
  -BomFile .\evidence\sbom\python-before.cdx.json `
  -ProjectName "python-requirements-lab" `
  -ProjectVersion "before" `
  -ApiKey "PASTE_API_KEY_HERE"
```

## 7. Stop services

```powershell
.\scripts\Stop-Lab.ps1
```

Reset database only when needed:

```powershell
.\scripts\Stop-Lab.ps1 -Reset
```
