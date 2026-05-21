# EU CRA Mapping Note

This document maps the lab to selected Cyber Resilience Act preparation concepts. It is not legal advice and it is not a compliance statement.

## What this lab helps demonstrate

| CRA-adjacent concept | Lab artefact |
|---|---|
| Component visibility | CycloneDX SBOM files |
| Vulnerability awareness | pip-audit output and Dependency-Track analysis if configured |
| Evidence retention | `evidence/` folder and CI artifacts |
| Vulnerability triage process | `docs/vulnerability-review-template.md` and runbook |
| Build/release repeatability | GitHub Actions and Azure DevOps reference YAML |

## What this lab does not prove

- Secure product design.
- Secure coding practice.
- Full vulnerability disclosure process.
- Complete incident response process.
- CRA conformity assessment.
- CE marking readiness.
- Legal classification of the product.

## CRA reporting trigger note

CRA reporting is not triggered by a scanner score alone. Reporting is a separate assessment based on evidence of active exploitation or a severe incident affecting the product.
