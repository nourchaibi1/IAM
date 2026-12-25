# Active Directory Hardening

## Goal

Reduce common domain risks with Group Policy, safer legacy protocol settings, auditing, and a separate fine-grained password policy for the project's privileged account.

## Steps and commands

1. Review [`02-hardening.ps1`](../scripts/02-hardening.ps1) and verify the target GPO and domain before running it.
2. From an elevated PowerShell session on the project domain controller:

   ```powershell
   Import-Module ActiveDirectory
   Import-Module GroupPolicy
   .\scripts\02-hardening.ps1
   ```

3. The script configures `GPO-AD-Security-Hardening`, sets the SMBv1 and NTLM compatibility registry values, links the GPO to the Domain Controllers OU, and configures `Privileged-Accounts-Policy` for `adm-jdoe`.
4. The effective configuration disables SMBv1, keeps SMBv2 enabled, enforces NTLMv2, and refuses LM and NTLMv1. The AES-only Kerberos restriction was removed after it affected integrations.
5. `GPO-Advanced-Auditing` is linked to Domain Controllers. Its configuration is not included in the repository scripts.

The script was not run during this repository update. It does not check for existing GPOs or policies before configuring them.

## Verification commands

These read-only checks are examples and were not executed here:

```powershell
Get-GPO -Name GPO-AD-Security-Hardening
Get-GPInheritance -Target 'OU=Domain Controllers,DC=lab,DC=local'
Get-GPRegistryValue -Name GPO-AD-Security-Hardening `
  -Key 'HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters' `
  -ValueName SMB1
Get-GPRegistryValue -Name GPO-AD-Security-Hardening `
  -Key 'HKLM\SYSTEM\CurrentControlSet\Control\Lsa' `
  -ValueName LmCompatibilityLevel
Get-ADFineGrainedPasswordPolicy -Identity Privileged-Accounts-Policy
```

## Screenshot proof

![SMBv1 policy](../screenshots/02-hardening/smbv1-disabled.png)

![Hardening GPO link](../screenshots/02-hardening/hardening-gpo-link.png)

![Advanced audit policy](../screenshots/02-hardening/advanced-audit-policy-override.png)

![Advanced auditing GPO linked](../screenshots/02-hardening/advanced-auditing-gpo-linked.png)

![Settings verification](../screenshots/02-hardening/settings-verified.png)

## Result and challenges

PingCastle privileged-account risk fell from 70 to 20. The overall score moved from 70 to 68 because the Anomalies category increased from 53 to 68 and remained the highest category. The AES-only Kerberos restriction was a compatibility challenge.

## Next improvements

Remaining work includes backup coverage, LAPS, centralized auditing, and event forwarding. The audit GPO configuration is not present in the repository files.
