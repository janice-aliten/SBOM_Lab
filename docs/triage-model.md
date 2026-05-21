# Vulnerability Triage Model

## Triage objective

The objective is to separate scanner output into defensible action categories.

## Minimum review fields

| Field | Required decision |
|---|---|
| Component | Which dependency is affected? |
| Version | Which package version is present? |
| Vulnerability ID | CVE, GHSA, OSV, or datasource identifier |
| Severity | Critical / High / Medium / Low / Informational |
| EPSS | Prioritisation signal only |
| Exploit evidence | Is there confirmed active exploitation? |
| Product exposure | Is the vulnerable function reachable in this product? |
| Fix path | Upgrade, patch, replace, mitigate, suppress, accept |
| Owner | Who will act? |
| Due date | When should action complete? |
| Evidence | Link to SBOM, ticket, release, test result, or exception approval |

## Analysis states

Use a small set of states:

| State | Meaning |
|---|---|
| New | Not yet reviewed |
| Investigating | Under technical review |
| Exploitable | Evidence suggests the product is affected/reachable |
| Not affected | Component present but vulnerable path not used or not applicable |
| Mitigated | Compensating control or configuration reduces practical risk |
| Fixed | Dependency upgraded or patch applied and verified |
| Accepted | Risk accepted with documented owner, reason, and review date |

## EPSS handling

EPSS can help prioritise review order, but it is not proof of active exploitation. Do not use EPSS alone as a legal reporting trigger.
