# Configures and links the hardening GPO. Test in the isolated project environment first.
$gpo = "GPO-AD-Security-Hardening"
New-GPO -Name $gpo
Set-GPRegistryValue -Name $gpo -Key "HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters" -ValueName SMB1 -Type DWord -Value 0
Set-GPRegistryValue -Name $gpo -Key "HKLM\SYSTEM\CurrentControlSet\Control\Lsa" -ValueName LmCompatibilityLevel -Type DWord -Value 5
New-GPLink -Name $gpo -Target "OU=Domain Controllers,DC=lab,DC=local"

New-ADFineGrainedPasswordPolicy -Name "Privileged-Accounts-Policy" -Precedence 10 `
    -MinPasswordLength 14 -ComplexityEnabled $true -PasswordHistoryCount 12 `
    -MaxPasswordAge "60.00:00:00" -LockoutThreshold 5 `
    -LockoutDuration "00:30:00" -LockoutObservationWindow "00:30:00"
Add-ADFineGrainedPasswordPolicySubject -Identity "Privileged-Accounts-Policy" -Subjects "adm-jdoe"
