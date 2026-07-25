# audit-ad-security.ps1
# Active Directory Security Assessment Audit

Import-Module ActiveDirectory

Write-Host "Running Active Directory Security Audit..." -ForegroundColor Cyan

# 1. Audit Accounts with Password Never Expires
$neverExp = Get-ADUser -Filter {PasswordNeverExpires -eq $true -and Enabled -eq $true} | Select-Name, SamAccountName
Write-Host "Accounts with Password Never Expires: $($neverExp.Count)" -ForegroundColor Yellow

# 2. Audit Accounts with Unconstrained Delegation
$unconstrained = Get-ADUser -Filter {TrustedForDelegation -eq $true} | Select-Object Name, SamAccountName
Write-Host "Accounts with Unconstrained Delegation: $($unconstrained.Count)" -ForegroundColor Red

Write-Host "AD Audit Completed." -ForegroundColor Green
