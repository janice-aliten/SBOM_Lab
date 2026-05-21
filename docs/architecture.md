# Architecture

## Local lab services

```text
Browser
  |
  | http://localhost:8080
  v
Dependency-Track Frontend
  |
  | http://localhost:8081
  v
Dependency-Track API Server
  |
  | JDBC
  v
PostgreSQL
```

## Ports

| Service | Host port | Container port | Purpose |
|---|---:|---:|---|
| Dependency-Track Frontend | 8080 | 8080 | Browser UI |
| Dependency-Track API Server | 8081 | 8080 | REST API / SBOM upload |
| PostgreSQL | internal only | 5432 | Dependency-Track database |

## Evidence flow

```text
samples/python/requirements-before.txt
samples/python/requirements-after.txt
        |
        +--> CycloneDX Python generator --> evidence/sbom/*.cdx.json --> Dependency-Track
        |
        +--> pip-audit                  --> evidence/audit/*.json     --> vulnerability evidence
```

## Design choices

- PostgreSQL is used instead of the embedded evaluation database.
- API server and frontend are separated.
- Generated evidence is written under `evidence/` and ignored by Git by default.
- GitHub Actions and Azure DevOps reference pipelines generate evidence artifacts without committing generated output.
