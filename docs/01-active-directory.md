# Active Directory

## Goal

Build the project domain and its OU and group structure on Windows Server 2022, then use security groups for basic role-based access control.

## Environment details

DC01 is the domain controller for `lab.local`, with internal address `192.168.56.10` and VMware NAT/SSH address `192.168.142.158`. The domain functional level is Windows Server 2016. The OU layout includes `UserAccounts`, `Privileged`, `ServiceAccounts`, `Groups`, and `Servers`.

## Steps and commands

1. Confirm the target is the isolated project domain controller and that the Active Directory module is available.
2. Review the OU and group names in [`01-ad-structure.ps1`](../scripts/01-ad-structure.ps1).
3. From an elevated PowerShell session at the repository root, run:

   ```powershell
   Import-Module ActiveDirectory
   .\scripts\01-ad-structure.ps1
   ```

4. The script creates the OUs and the global security groups `GG-SOC-Admins` and `GG-SOC-Users`.
5. `jdoe` is in `GG-SOC-Admins`, and `asmith` is in `GG-SOC-Users`.

The script was not run during this repository update. It creates objects without checking whether they already exist, so review the target domain before running it again.

## Verification commands

These are suggested read-only checks; they were not executed as part of this update.

```powershell
Get-ADDomain
Get-ADDomainController -Identity DC01
Get-ADOrganizationalUnit -Filter * | Select-Object Name, DistinguishedName
Get-ADGroup -Identity GG-SOC-Admins
Get-ADGroup -Identity GG-SOC-Users
Get-ADGroupMember -Identity GG-SOC-Admins
Get-ADGroupMember -Identity GG-SOC-Users
```

## Screenshot proof

![Domain controller details](../screenshots/01-active-directory/domain-controller.png)

![Domain verification](../screenshots/01-active-directory/domain-verification.png)

![OU structure](../screenshots/01-active-directory/ou-structure.png)

![Group membership](../screenshots/01-active-directory/group-memberships.png)

![Service accounts](../screenshots/01-active-directory/service-accounts.png)

## Result

The project environment has a domain controller, AD-integrated DNS zones, the documented OU structure, service accounts, and RBAC group membership. The AD domain and OU structure are project examples.
