# midPoint Identity Lifecycle

## Goal

Use midPoint to read HR changes and apply joiner, mover, and leaver updates in Active Directory over LDAPS.

## Project process

An Ubuntu VM runs midPoint and Docker operations, with AD on DC01. The LDAPS certificate for `dc01.lab.local` is valid and issued by `LAB-ROOT-CA`. Automated synchronization runs every minute.

Commands recorded for the Ubuntu VM include:

```bash
sudo ip link set ens33 up
sudo dhclient ens33
ip -br address show ens33
docker start midpoint
docker ps
```

The project's configured cron schedule ran once per minute, and three successful runs returned HTTP 204 responses. The original script was lost. The reference implementation below was written after the project and operates directly on AD; it is not the original midPoint integration.

[`jml-sync-reference.ps1`](../scripts/jml-sync-reference.ps1): Reference implementation of the JML rules, written after the project. It is untested and works directly on Active Directory; it is not the original scheduled midPoint integration. Preview it with `-WhatIf` before any use. The sample CSV is illustrative and uses `employeeId,department,status`, with `employeeId` as the unique key.

## JML rules

| Event | HR change | Active Directory action | Project example |
|---|---|---|---|
| Joiner | New active worker | Provision and enable account; assign the role group | E002 was enabled and assigned to `GG-SOC-Users` |
| Mover | Department changes from Engineering to SOC | Update the role group from `GG-SOC-Users` to `GG-SOC-Admins` | E001 was enabled and assigned to `GG-SOC-Admins` |
| Leaver | Worker status changes to inactive | Disable account and remove SOC group access | E001 was disabled and removed from both SOC groups |

These are the project's JML rules and outcomes. The supplied scripts were not tested here.

## Screenshot proof

![HR CSV import task succeeded](../screenshots/03-midpoint-jml/hr-csv-import-task-success.png)

![Imported HR users](../screenshots/03-midpoint-jml/midpoint-imported-hr-users.png)

![LDAPS resource result](../screenshots/03-midpoint-jml/midpoint-ldaps-resource-success.png)

![Joiner account in Active Directory](../screenshots/03-midpoint-jml/joiner-e001-in-active-directory.png)

Manual PowerShell evidence for the Mover RBAC update:

![Manual Mover RBAC group update](../screenshots/03-midpoint-jml/mover-rbac-group-updated.png)

![Automated HR-linked user update](../screenshots/03-midpoint-jml/automatic-hr-linked-user-update.png)

![Leaver enforcement log](../screenshots/03-midpoint-jml/automatic-leaver-enforcement-log.png)

![Mover enforcement log](../screenshots/03-midpoint-jml/automatic-mover-enforcement-log.png)

## Sample HR CSV

[`sample_hr.csv`](sample_hr.csv) contains fictional sample records and is labelled as illustrative. Its header names have not been verified against a live HR feed or the midPoint resource mapping. Do not import it into the project environment until the expected schema is confirmed.

## Result and next improvements

The project automation applied HR changes through midPoint to AD on a one-minute schedule. The included reference implementation operates directly on AD and does not reproduce the original midPoint sync integration. The original deployment configuration, CSV mapping, and cron command remain unavailable.
