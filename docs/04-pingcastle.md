# PingCastle Assessment

## Goal

Use PingCastle health checks to identify Active Directory risks, apply project remediations, and compare before and after results.

## Steps and remediations

The PingCastle health check was followed by these AD changes:

- Enable delegation protection for privileged accounts.
- Empty Schema Admins and remove unnecessary administrative rights.
- Enable Active Directory Recycle Bin.
- Protect OUs from accidental deletion.

The exact PingCastle command line and product version are unavailable, so no invocation is provided here.

## Screenshot proof

![PingCastle health check before remediation](../screenshots/04-pingcastle/before.png)

![PingCastle HTML report summary](../screenshots/04-pingcastle/pingcastle-html-report-summary.png)

![OU deletion protection](../screenshots/04-pingcastle/organizational-units-deletion-protection.png)

![PingCastle result after remediation](../screenshots/04-pingcastle/after.png)

## Result

| Category | Before | After |
|---|---:|---:|
| Domain risk | 70 | 68 |
| Privileged accounts | 70 | 20 |
| Stale objects | 31 | 31 |
| Trusts | 0 | 0 |
| Anomalies | 53 | 68 |

PingCastle's overall score is the highest category score. The privileged-account score improved by 50 points, while the increase in Anomalies limited the overall improvement to two points.

## Remaining work

Remaining operational improvements are backup coverage, LAPS, centralized auditing, and event forwarding. PingCastle was not rerun for this repository update.
