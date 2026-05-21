# Validation Notes

## Static validation before first run

Run from the repository root:

```powershell
docker compose config
Get-ChildItem -Recurse
```

Expected structure should include:

```text
.github/workflows/sbom-scan.yml
docker-compose.yml
requirements-tools.txt
.env.example
.gitignore
docs/
evidence/.gitkeep
pipelines/azure-devops-sbom.yml
runbooks/vulnerability-response.md
samples/python/requirements-before.txt
samples/python/requirements-after.txt
scripts/
```

Unexpected items to remove:

```text
.env
sbom-lab-v2.tar.gz
legacy vulnerable/fixed requirement filenames from older drafts
pipelines/github-actions-sbom.yml
{scripts,samples/
{scripts,samples/python,sbom,evidence,docs,pipelines,runbooks}/
```

## Runtime validation after Docker start

```powershell
docker compose ps
.\scripts\Check-DependencyTrack.ps1
```

If startup fails:

```powershell
docker compose logs apiserver --tail 100
docker compose logs frontend --tail 100
docker compose logs postgres --tail 100
```

## Evidence validation

```powershell
.\scripts\Invoke-LabEvidence.ps1
Get-ChildItem .\evidence\sbom
Get-ChildItem .\evidence\audit
```

Expected generated files:

```text
python-before.cdx.json
python-after.cdx.json
python-before-pip-audit.json
python-after-pip-audit.json
```
