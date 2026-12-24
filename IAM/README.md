# IAM: Identity and Access Management Lab

Automated identity lifecycle from HR data to Active Directory and single sign-on, with AD hardening and auditing.

```mermaid
flowchart LR
  HR[HR CSV] --> MP[midPoint] -->|LDAPS| AD[Active Directory]
  AD -->|LDAPS| KC[Keycloak] -->|OIDC| T[Token with groups claim]
  PC[PingCastle] -.audits.-> AD
```

## Highlights

- **Joiner-Mover-Leaver** automated every minute: provisioning, role change, access revocation
- **RBAC** through AD security groups
- **Keycloak federation** with AD groups in OIDC tokens
- **Hardening:** PingCastle privileged-account risk reduced from **70 to 20** (overall 70 to 68)

![Token groups claim](screenshots/05-keycloak/token-groups-claim.png)

## Stack

Windows Server 2022, Active Directory, midPoint, Keycloak, PingCastle, Docker, Ubuntu

## Documentation

1. [Active Directory](docs/01-active-directory.md)
2. [Hardening](docs/02-hardening.md)
3. [midPoint and JML](docs/03-midpoint-jml.md)
4. [PingCastle](docs/04-pingcastle.md)
5. [Keycloak](docs/05-keycloak.md)

Setup scripts are in [`scripts/`](scripts). This is an isolated lab, not a production configuration.
