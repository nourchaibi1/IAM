# Keycloak Federation

## Goal

Connect Keycloak to Active Directory over LDAPS, synchronize users and groups, and verify the groups claim in an OIDC test token.

## Steps and commands

The realm is `hybrid-iam-lab`. Start and inspect the container with:

```bash
docker start keycloak
docker ps
```

Keycloak federates with AD over LDAPS, synchronizes users E001 and E002 and their groups, and uses an OIDC client. A Direct Access Grant was used to check the groups claim for API testing. This token test does not prove a complete application SSO deployment.

## Screenshot proof

![AD users synchronized](../screenshots/05-keycloak/users-synced.png)

![AD groups synchronized](../screenshots/05-keycloak/group-sync.png)

![Groups mapper](../screenshots/05-keycloak/groups-mapper.png)

![Groups claim in token](../screenshots/05-keycloak/token-groups-claim.png)

## Result and next improvements

Keycloak uses LDAPS federation, synchronizes users and groups, and returns a groups claim in the OIDC test token. The Keycloak version, container configuration, client export, and production application integration are unavailable. Add sanitized configuration exports and a full application SSO test if those details become available.
