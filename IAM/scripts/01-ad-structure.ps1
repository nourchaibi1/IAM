# Recreates the OUs and role groups. Run on the DC.
$base = "DC=lab,DC=local"
"UserAccounts","Privileged","ServiceAccounts","Groups","Servers" | ForEach-Object {
    New-ADOrganizationalUnit -Name $_ -Path $base
}
"GG-SOC-Admins","GG-SOC-Users" | ForEach-Object {
    New-ADGroup -Name $_ -GroupScope Global -GroupCategory Security -Path "OU=Groups,$base"
}
