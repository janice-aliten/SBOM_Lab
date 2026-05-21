# Production Readiness Gap

This mini lab is not production-ready. Before using this pattern for company software, close the gaps below.

## Deployment and infrastructure

| Area | Lab state | Production requirement |
|---|---|---|
| Container images | Version-pinned for lab repeatability | Formal upgrade and vulnerability management |
| TLS | Not configured | HTTPS/TLS termination |
| Authentication | Local Dependency-Track account model | SSO/RBAC where appropriate |
| Database | Local PostgreSQL Docker volume | Managed or backed-up PostgreSQL |
| Backups | Not configured | Scheduled backup and restore test |
| Monitoring | Basic health checks only | Logs, alerts, capacity monitoring |
| Secrets | Local `.env` only | Secret store or CI/CD secret variables |
| Network exposure | Localhost lab | Network segmentation and firewall controls |

## Process and governance

| Area | Lab state | Production requirement |
|---|---|---|
| SBOM generation | Manual or sample pipeline | Build/release pipeline integration |
| SBOM retention | Local evidence folder / CI artifacts | Retention policy per release/version |
| Vulnerability triage | Manual template | Owned workflow with SLAs |
| Exceptions | Template only | Approval process and review dates |
| CRA mapping | Educational note | Formal legal/product classification review |
| Reporting | Not implemented | Incident/exploitation assessment and notification workflow |

## Repository safety

Do not commit:

- API keys;
- `.env` files;
- customer names;
- company/product SBOMs;
- internal URLs, usernames, IPs, or tokens;
- vulnerability evidence that exposes real internal systems.
