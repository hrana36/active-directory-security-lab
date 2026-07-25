# ad-hardening-policy.ps1
# Active Directory GPO Security Hardening Script

Import-Module ActiveDirectory

Write-Host "Enforcing Active Directory Hardening Policies..." -ForegroundColor Cyan

# 1. Enforce Account Lockout Policy (Threshold: 5 attempts, Duration: 30 mins)
Set-ADDefaultDomainPasswordPolicy -Identity (Get-ADDomain).distinguishedName -LockoutDuration "00:30:00" -LockoutObservationWindow "00:30:00" -AccountLockoutThreshold 5

# 2. Require Kerberos Pre-Authentication for all users
Get-ADUser -Filter {DoesNotRequirePreAuth -eq $true} | Set-ADUser -DoesNotRequirePreAuth $false

Write-Host "Active Directory Security Policies Applied." -ForegroundColor Green
