# Identity and Access Management Lab

Academic team project by seven students at ESPRIT. The lab connects a sample HR-driven identity lifecycle to Active Directory, applies domain hardening, and demonstrates Keycloak federation and PingCastle assessment in a VMware environment.

## Architecture

```mermaid
flowchart LR
  HR[HR CSV] --> MP[midPoint<br/>IGA and JML]
  MP -->|LDAP / LDAPS| AD[Active Directory<br/>DC01 · lab.local]
  AD -->|LDAPS federation| KC[Keycloak]
  KC -->|OIDC test token<br/>groups claim| APP[API test client]
  PC[PingCastle] -. health check .-> AD
```

The lab runs on VMware. DC01 (Windows Server 2022) hosts Active Directory and DNS for lab.local. An Ubuntu VM runs midPoint and Keycloak in Docker.

## Project process

1. Import HR records into midPoint.
2. Synchronize identities to Active Directory over LDAP/LDAPS.
3. Apply joiner, mover, and leaver changes to account state and group membership.
4. Federate Keycloak with AD over LDAPS and test an OIDC token containing a `groups` claim.
5. Assess and remediate AD findings with PingCastle.

**SSO foundation:** Keycloak with AD federation over LDAPS and OIDC tokens with a groups claim.

## Results

- Joiner: E002 was provisioned, enabled, and assigned to `GG-SOC-Users`.
- Mover: E001 changed from Engineering to SOC and from `GG-SOC-Users` to `GG-SOC-Admins`.
- Leaver: an inactive E001 account was disabled and removed from the SOC groups.
- JML synchronization is automated on a one-minute schedule, with three successful executions and HTTP 204 responses.
- PingCastle privileged-account risk moved from 70 to 20. Domain risk moved from 70 to 68; Anomalies rose from 53 to 68.
- Keycloak synchronizes AD users and groups and produces OIDC tokens with a groups claim. A complete application SSO rollout is not established.

The repository scripts were not run as part of this documentation update.

## Skills shown

Active Directory structure and RBAC, Group Policy, SMB and NTLM hardening, advanced auditing, fine-grained password policy, LDAP/LDAPS, certificate validation, identity lifecycle automation, Docker operations, Keycloak federation, OIDC claims, and PingCastle assessment.

## Selected evidence

- [Active Directory OU structure](screenshots/01-active-directory/ou-structure.png) · [Domain verification](screenshots/01-active-directory/domain-verification.png)
- [Hardening settings](screenshots/02-hardening/settings-verified.png) · [Advanced auditing policy](screenshots/02-hardening/advanced-audit-policy-override.png)
- [HR import completed](screenshots/03-midpoint-jml/hr-csv-import-task-success.png) · [Automated HR update](screenshots/03-midpoint-jml/automatic-hr-linked-user-update.png)
- [PingCastle before](screenshots/04-pingcastle/before.png) · [PingCastle after](screenshots/04-pingcastle/after.png)
- [Keycloak groups claim](screenshots/05-keycloak/token-groups-claim.png)

## How to run

Use an isolated lab domain controller with the Active Directory and Group Policy PowerShell modules. Review each script and confirm its target objects before running it from the repository root in an elevated session:

```powershell
Import-Module ActiveDirectory
Import-Module GroupPolicy
.\scripts\01-ad-structure.ps1
.\scripts\02-hardening.ps1
```

The PowerShell scripts create OUs, groups, a GPO, and a fine-grained password policy. They were not tested during this update. To preview the JML reference implementation without making system changes, run:

```powershell
Import-Module ActiveDirectory
.\scripts\jml-sync-reference.ps1 -CsvPath .\docs\sample_hr.csv -WhatIf
```

[`jml-sync-reference.ps1`](scripts/jml-sync-reference.ps1): Reference implementation of the JML rules, written after the lab. It is untested and works directly on Active Directory. Use `-WhatIf` to preview. The sample headers are `employeeId,department,status`; `employeeId` is the unique key. These headers have not been checked against a live HR feed.

## Challenges and next improvements

An AES-only Kerberos restriction had to be rolled back to avoid breaking integrations. PingCastle privileged-account risk improved while the Anomalies category increased and limited the overall score change. Remaining operational improvements include backup coverage, LAPS, centralized auditing, and event forwarding.

## Documentation

1. [Active Directory](docs/01-active-directory.md)
2. [Hardening](docs/02-hardening.md)
3. [midPoint and JML](docs/03-midpoint-jml.md)
4. [PingCastle](docs/04-pingcastle.md)
5. [Keycloak](docs/05-keycloak.md)
