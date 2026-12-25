<#
Reference implementation of the JML rules, written after the project. Untested.
Works directly on Active Directory. Preview first:
  .\jml-sync-reference.ps1 -CsvPath .\hr.csv -WhatIf
CSV headers: employeeId,department,status
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][string]$CsvPath,
    [string]$UserOU = "OU=UserAccounts,DC=lab,DC=local",
    [string]$LogPath = ".\jml-sync.log"
)
$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

$roles = @{ SOC = "GG-SOC-Admins"; Engineering = "GG-SOC-Users" }
$initialPassword = $null

function Write-Log($Message) {
    Add-Content -Path $LogPath -Value "$(Get-Date -Format s) $Message" -WhatIf:$false
    Write-Host $Message
}

foreach ($row in Import-Csv $CsvPath) {
    $id = "$($row.employeeId)".Trim()
    if ($id -notmatch '^E\d+$') { Write-Log "SKIP invalid ID '$id'"; continue }
    $user = Get-ADUser -Filter "SamAccountName -eq '$id'" -Properties MemberOf

    # Leaver
    if ($row.status -eq "inactive") {
        if ($user -and $PSCmdlet.ShouldProcess($id, "Disable and revoke roles")) {
            Disable-ADAccount -Identity $user
            foreach ($group in $roles.Values) {
                if ($user.MemberOf -like "CN=$group,*") {
                    Remove-ADGroupMember -Identity $group -Members $user -Confirm:$false
                }
            }
            Write-Log "$id LEAVER disabled, access revoked"
        }
        continue
    }

    $target = $roles["$($row.department)"]
    if ($row.status -ne "active" -or -not $target) { Write-Log "SKIP $id unknown status or department"; continue }

    # Joiner
    if (-not $user) {
        if (-not $PSCmdlet.ShouldProcess($id, "Provision account in $target")) { continue }
        if (-not $initialPassword) { $initialPassword = Read-Host "Initial password" -AsSecureString }
        New-ADUser -Name $id -SamAccountName $id -UserPrincipalName "$id@lab.local" -Path $UserOU `
            -AccountPassword $initialPassword -ChangePasswordAtLogon $true -Enabled $true
        Add-ADGroupMember -Identity $target -Members $id
        Write-Log "$id JOINER provisioned, $target"
        continue
    }

    # Mover / returning user
    if ($PSCmdlet.ShouldProcess($id, "Enable and set role $target")) {
        Enable-ADAccount -Identity $user
        foreach ($group in $roles.Values) {
            if ($group -ne $target -and ($user.MemberOf -like "CN=$group,*")) {
                Remove-ADGroupMember -Identity $group -Members $user -Confirm:$false
                Write-Log "$id MOVER removed $group"
            }
        }
        if (-not ($user.MemberOf -like "CN=$target,*")) {
            Add-ADGroupMember -Identity $target -Members $user
            Write-Log "$id MOVER added $target"
        }
    }
}
