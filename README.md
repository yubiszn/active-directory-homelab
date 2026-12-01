# Active Directory & Enterprise IAM Lab

**Windows Server 2025 | Active Directory | PowerShell | IAM | Group Policy | VirtualBox**

## Project Overview

This project involves building and securing a simulated enterprise Windows environment using Windows Server 2025 and Active Directory Domain Services (AD DS).

The lab demonstrates practical skills in centralized identity management, user and group administration, domain authentication, access control, security policy configuration, and PowerShell automation.

The environment simulates an organization with four business departments and 100 fictional employee accounts.

## Technologies & Tools

- **Operating Systems:** Windows Server 2025 Standard, Windows 11 Pro
- **Virtualization:** Oracle VirtualBox
- **Directory Services:** Active Directory Domain Services (AD DS)
- **Networking:** DNS, Virtual Networking, Static IP Configuration, DHCP
- **Automation:** PowerShell, CSV
- **Administration:** Active Directory Users and Computers (ADUC), DNS Manager, Group Policy Management Console (GPMC)
- **Security:** Identity and Access Management (IAM), Kerberos, Group Policy, NTFS Permissions, Role-Based Access Control (RBAC)

## Project Components

### 1. Enterprise Infrastructure

- Deploy and configure a Windows Server 2025 domain controller.
- Establish the `adlab.local` Active Directory domain.
- Configure DNS and isolated VirtualBox networking.
- Assign a static IP address to the domain controller.
- Configure client network settings and domain name resolution.
- Integrate a Windows 11 client into the domain.

### 2. Identity & Access Management

- Design departmental Organizational Units (OUs).
- Create departmental security groups.
- Implement role-based access control and least-privilege principles.
- Automate provisioning of 100 fictional employee accounts using PowerShell and CSV.
- Organize provisioned users into departmental OUs and security groups.
- Demonstrate centralized user account administration.

### 3. Security Policies & Access Control

- Create and configure Group Policy Objects (GPOs).
- Configure password complexity, minimum password length, and password expiration settings.
- Configure account lockout settings.
- Configure departmental drive mappings.
- Apply desktop wallpaper and workstation restrictions.
- Configure removable storage access restrictions.
- Configure shared departmental folders and access permissions.

### 4. Security Analysis

- Develop an enterprise asset inventory and classification framework.
- Classify assets according to sensitivity and business criticality.
- Identify Active Directory and identity-related security threats.
- Evaluate compromised account and excessive privilege scenarios.
- Document potential attack paths, business impact, and recommended mitigations.

### 5. Testing & Validation

- Verify network connectivity and DNS resolution.
- Validate domain authentication from the Windows 11 client.
- Verify domain membership and directory services.
- Test Group Policy behavior using a standard domain account.
- Document test results and supporting evidence.

## Repository Structure

```text
active-directory-homelab/
│
├── README.md
│
├── documentation/
│   ├── project-overview.md
│   ├── infrastructure-blueprint.md
│   ├── network-configuration.md
│   ├── active-directory-configuration.md
│   ├── identity-and-access-management.md
│   ├── group-policy.md
│   └── testing-and-validation.md
│
├── scripts/
│   └── create-users.ps1
│
├── data/
│   └── sample-employees.csv
│
├── screenshots/
│   ├── infrastructure/
│   ├── active-directory/
│   ├── group-policy/
│   └── testing/
│
└── reports/
    ├── asset-inventory.md
    ├── asset-classification.md
    ├── threat-assessment.md
    └── risk-mitigation.md
```

## Current Progress

**Status: In Progress**

**Completed:**
- Deployed a Windows Server 2025 Standard Evaluation virtual machine.
- Installed Active Directory Domain Services and promoted the server to a domain controller.
- Established the `adlab.local` Active Directory domain.
- Configured DNS and VirtualBox networking.
- Deployed a Windows 11 client and successfully joined it to the domain.
- Created the departmental OU structure for IT, HR, Accounting, and Engineering.
- Created departmental security groups and configured initial user memberships.
- Created and configured six Group Policy Objects.
- Verified client connectivity and DNS resolution.
- Successfully tested the Control Panel restriction using a standard domain account.
- Created the employee CSV containing 100 fictional employee records.
- Developed and executed the PowerShell user provisioning script.
- Automated creation of 100 employee accounts and their organization into departmental OUs.
- Assigned provisioned users to their corresponding departmental security groups.
- Verified successful user provisioning.
- Created the GitHub project repository and supporting documentation.

**Upcoming:**
- Complete the enterprise asset inventory and classification.
- Develop the identity threat assessment and risk mitigation reports.
- Complete the remaining project documentation.

## Project Outcomes

Upon completion, this project will demonstrate:

- Enterprise-style Active Directory infrastructure deployment and administration.
- Automated identity provisioning and account management using PowerShell.
- Centralized authentication and authorization.
- Departmental security group administration and access controls.
- Group Policy configuration and workstation security restrictions.
- Enterprise asset classification and identity-related threat assessment.
- Practical security testing and documentation.

## Disclaimer

This is an isolated personal homelab developed for educational and professional portfolio purposes. It simulates selected enterprise identity and infrastructure security practices and does not represent a production enterprise deployment. All employee accounts and organizational data are fictional.
