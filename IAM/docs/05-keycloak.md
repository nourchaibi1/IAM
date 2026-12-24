# Keycloak

Realm `hybrid-iam-lab` federates AD over LDAPS and syncs users and groups. An OIDC token (Direct Access Grant, used for API testing) carries the `groups` claim.

## Users synced

![users-synced](../screenshots/05-keycloak/users-synced.png)

## Group sync

![group-sync](../screenshots/05-keycloak/group-sync.png)

## Groups mapper

![groups-mapper](../screenshots/05-keycloak/groups-mapper.png)

## Token groups claim

![token-groups-claim](../screenshots/05-keycloak/token-groups-claim.png)
