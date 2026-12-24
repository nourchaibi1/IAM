# midPoint Identity Lifecycle

## Goal

Use midPoint to read HR changes and apply joiner, mover, and leaver updates in Active Directory over LDAPS.

## Lab process

An Ubuntu VM runs midPoint and Docker operations, with AD on DC01. The LDAPS certificate for `dc01.lab.local` is valid and issued by `LAB-ROOT-CA`. Automated synchronization runs every minute.

Commands recorded for the Ubuntu VM include:

```bash
sudo ip link set ens33 up
sudo dhclient ens33
ip -br address show ens33
docker start midpoint
docker ps
```

A cron job runs the synchronization script once per minute. The script path and exact cron command are unavailable, so they are not reproduced here. Three successful runs returned HTTP 204 responses. This repository update did not execute the job.

## JML rules

| Event | HR change | Active Directory action | Lab example |
|---|---|---|---|
| Joiner | New active worker | Create and enable account; assign the role group | E002 was enabled and assigned to `GG-SOC-Users` |
| Mover | Department changes from Engineering to SOC | Update the role group from `GG-SOC-Users` to `GG-SOC-Admins` | E001 was enabled and assigned to `GG-SOC-Admins` |
| Leaver | Worker status changes to inactive | Disable account and remove SOC group access | E001 was disabled and removed from both SOC groups |

These are the lab's JML rules and outcomes. The supplied scripts were not tested here.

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

[`sample_hr.csv`](sample_hr.csv) contains fictional sample records and is labelled as illustrative. Its header names have not been verified against the midPoint resource mapping. Do not import it into the lab until the expected schema is confirmed.

## Result and next improvements

The HR-to-midPoint-to-AD lifecycle applies automatic group enforcement. The repository does not contain the synchronization script or its deployment configuration, so another operator cannot reproduce the scheduled sync from this repository alone. Add those files as sanitized copies when available, and document the exact CSV mapping and cron command.
