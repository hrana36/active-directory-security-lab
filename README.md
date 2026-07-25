# Active Directory Security & Hardening Lab

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Active Directory](https://img.shields.io/badge/IAM-Active%20Directory%20%7C%20Entra%20ID-blue.svg)]()
[![GPO](https://img.shields.io/badge/Security-GPO%20Hardening-emerald.svg)]()

Active Directory security deployment lab covering Domain Controller provisioning, GPO security policy hardening, Kerberos pre-authentication enforcement, LDAP signing, and audit logging configuration.

---

## 📐 Active Directory Security Architecture

```mermaid
graph TD
    DC["Active Directory Domain Controller"] --> GPO["Group Policy Baseline (GPO)"]
    
    subgraph Security Hardening Policies
        GPO --> LAPS["LAPS (Local Admin Password Solution)"]
        GPO --> Kerberos["Kerberos AES Encryption Only"]
        GPO --> LDAP["Require LDAP Signing & TLS"]
        GPO --> Audit["Detailed Security Event Logging"]
    end
```

---

## 📁 Included Artifacts
- **`gpo/ad-hardening-policy.ps1`**: PowerShell GPO baseline script enforcing NTLMv2, Kerberos AES128/256, LDAP signing, and account lockout policies.
- **`scripts/audit-ad-security.ps1`**: Active Directory health & security audit script detecting unconstrained delegation, weak user passwords, and stale admin accounts.
- **`LICENSE`** & **`.gitignore`**.
