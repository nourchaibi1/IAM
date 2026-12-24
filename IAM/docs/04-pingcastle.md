# PingCastle

| Category | Before | After |
|---|---|---|
| Domain risk | 70 | 68 |
| Privileged accounts | 70 | 20 |
| Stale objects | 31 | 31 |
| Trusts | 0 | 0 |
| Anomalies | 53 | 68 |

Fixes: delegation protection, Schema Admins emptied, unneeded admin rights removed, AD Recycle Bin, OU deletion protection.

The overall score is the highest category score, so the Anomalies increase limits it to 68. Remaining work: backup, LAPS, centralized auditing and event forwarding.

## Before

![before](../screenshots/04-pingcastle/before.png)

## After

![after](../screenshots/04-pingcastle/after.png)
