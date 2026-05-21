# Why Dependency-Track May Show Zero Vulnerabilities

## Observed lab behaviour

In local testing, Dependency-Track successfully imported the Python SBOM and showed the expected package components, but it displayed zero vulnerabilities.

This means the SBOM import and component inventory worked. It does not prove the package set is safe.

## Likely reason

Dependency-Track relies on configured datasources and analyzers. For Python/PyPI components identified by Package URL (`pkg:pypi/...`), vulnerability matching depends on available analyzer/datasource support and configuration.

If only part of the datasource/analyzer path is active, Dependency-Track may import PyPI components but not produce expected vulnerability matches.

## Lab decision

This lab keeps Dependency-Track for:

- SBOM import;
- component inventory;
- project/version tracking;
- future API-upload practice.

For Python vulnerability proof, this lab adds `pip-audit`, which directly audits the same requirements files and writes JSON evidence under `evidence/audit/`.

## Correct interpretation

| Result | Meaning |
|---|---|
| Components imported | SBOM generation and Dependency-Track import worked |
| Zero vulnerabilities in Dependency-Track | Vulnerability matching did not produce findings in this local setup |
| pip-audit findings | Python dependency vulnerability evidence exists |

Do not interpret Dependency-Track zero findings as proof of no vulnerabilities unless the datasources and analyzers have been validated.
