# Hardening

SMBv1 disabled, NTLMv2 only (LM/NTLMv1 refused), advanced auditing, and a fine-grained password policy for privileged accounts. An AES-only Kerberos restriction was rolled back to avoid breaking integrations.

## Smbv1 disabled

![smbv1-disabled](../screenshots/02-hardening/smbv1-disabled.png)

## Ntlmv2

![ntlmv2](../screenshots/02-hardening/ntlmv2.png)

## Audit logon

![audit-logon](../screenshots/02-hardening/audit-logon.png)

## Audit directory

![audit-directory](../screenshots/02-hardening/audit-directory.png)

## Password policy

![password-policy](../screenshots/02-hardening/password-policy.png)

## Settings verified

![settings-verified](../screenshots/02-hardening/settings-verified.png)

## Gpos linked

![gpos-linked](../screenshots/02-hardening/gpos-linked.png)
