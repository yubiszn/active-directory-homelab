# Project Overview
## Active Directory & Enterprise Identity Security Lab

## 1. Project Purpose

The purpose of this project is to design, deploy, administer, and secure a simulated enterprise Windows environment using Windows Server 2025 and Active Directory Domain Services (AD DS).

The lab replicates foundational enterprise IT infrastructure and identity management practices within a virtualized environment. It provides hands-on experience implementing centralized authentication, directory services, user administration, access controls, security policies, and administrative automation.

The environment simulates an organization with four business departments and 100 fictional employee accounts.

## 2. Project Objectives

The primary objectives are to:

- Deploy and configure a Windows Server 2025 domain controller.
- Establish a centralized Active Directory domain and DNS infrastructure.
- Configure virtual networking and integrate a Windows 11 client.
- Design a departmental Organizational Unit (OU) structure.
- Automate user provisioning using PowerShell.
- Implement departmental security groups and role-based access controls.
- Apply centralized security policies through Group Policy.
- Configure departmental shared folders and access permissions.
- Evaluate identity-related security risks and document appropriate mitigations.
- Test and verify infrastructure functionality and security controls.

## 3. Technical Environment

The lab uses Oracle VirtualBox to host virtual machines on a Windows-based physical computer.

| Component | Configuration |
|---|---|
| Virtualization Platform | Oracle VirtualBox 7.2.22 |
| Server Operating System | Windows Server 2025 Standard Evaluation |
| Client Operating System | Windows 11 Pro |
| Domain Controller | ADServer |
| Client Virtual Machine | Client |
| Client Hostname | ADClient |
| Active Directory Domain | adlab.local |
| Directory Services | Active Directory Domain Services |
| Name Resolution | DNS |
| Automation | PowerShell |
| Administrative Tools | ADUC, DNS Manager, GPMC |
| Network Architecture | VirtualBox NAT Network |

## 4. Active Directory Architecture

The Active Directory environment represents a fictional enterprise with the following departmental structure:

- IT
- HR
- Accounting
- Engineering

Each department has its own Organizational Unit and associated security group. User accounts are organized according to departmental assignments and access requirements.

The directory structure supports centralized identity administration, group-based permissions, and organized account management.

A PowerShell provisioning script was developed to create 100 fictional employee accounts from a CSV file and assign them to their respective departmental OUs and security groups.

## 5. Infrastructure Architecture

The environment consists of two primary virtual machines.

**ADServer**
- Runs Windows Server 2025.
- Functions as the Active Directory domain controller.
- Hosts Active Directory Domain Services and DNS.
- Provides centralized domain authentication and directory administration.
- Manages domain identities, groups, and security policies.
- Uses a static IPv4 address of `10.0.2.15`.

**ADClient**
- Runs Windows 11 Pro.
- Connects to the `ADLab-Network` virtual network.
- Obtains its IP address through DHCP.
- Uses ADServer as its preferred DNS server.
- Joined the `adlab.local` domain.
- Provides a client environment for authentication, policy application, and access-control testing.

Both virtual machines communicate through the VirtualBox NAT Network named `ADLab-Network`.

## 6. Implementation Phases

### Phase 1 — Infrastructure Deployment

- Deployed Windows Server 2025 and Windows 11 virtual machines.
- Configured VirtualBox networking.
- Configured server static IP addressing and client DHCP.
- Installed Active Directory Domain Services and DNS.
- Promoted ADServer to a domain controller.
- Established the `adlab.local` domain.
- Joined the Windows 11 client to the domain.

### Phase 2 — Active Directory Administration

- Created departmental Organizational Units.
- Created departmental security groups.
- Developed a PowerShell script for bulk user provisioning.
- Generated 100 fictional employee records using CSV.
- Provisioned 100 domain user accounts.
- Organized accounts according to departmental structure.
- Assigned users to their corresponding departmental security groups.

### Phase 3 — Identity Security & Access Control

- Configured departmental security groups.
- Organized user accounts according to departmental roles.
- Configured departmental shared folders and access permissions.
- Established group-based access management.

### Phase 4 — Group Policy & Security Hardening

- Created and configured six Group Policy Objects.
- Configured password and account lockout policies.
- Configured departmental drive mapping.
- Applied desktop wallpaper restrictions.
- Restricted access to Control Panel and PC Settings.
- Configured USB storage restrictions.
- Tested the Control Panel restriction using a standard domain account.

### Phase 5 — Asset Classification & Threat Modeling

- Develop an enterprise asset inventory.
- Classify assets by sensitivity and business criticality.
- Identify threats targeting Active Directory and identity infrastructure.
- Evaluate compromised account and excessive privilege scenarios.
- Document potential attack paths, business impact, and mitigations.

### Phase 6 — Testing & Validation

- Verified network connectivity and DNS resolution.
- Validated domain controller LDAP service records.
- Confirmed successful domain membership and authentication.
- Verified user provisioning and departmental OU organization.
- Verified departmental security group membership.
- Tested the Control Panel restriction on the Windows 11 client.

## 7. Documentation & Evidence

The repository maintains technical documentation and supporting evidence throughout implementation.

| Directory | Purpose |
|---|---|
| `documentation/` | Technical architecture, configuration, and implementation records |
| `scripts/` | PowerShell automation and administration scripts |
| `data/` | Fictional employee data used for provisioning |
| `screenshots/` | Visual evidence of configuration and testing |
| `reports/` | Asset classification, threat assessments, and security analysis |

Each major implementation milestone is documented with configuration details, relevant screenshots, and validation results.

## 8. Project Scope & Limitations

This project is a personal educational homelab designed to simulate selected enterprise identity and infrastructure security practices.

The environment uses VirtualBox networking to connect its virtual machines. All employee accounts and organizational data are fictional.

The project focuses on foundational Windows enterprise infrastructure, Active Directory administration, identity security, access control, automation, and security analysis. It is intended for technical learning, experimentation, and professional portfolio demonstration rather than production deployment.

## 9. Project Status

**Status:** In Progress

The Windows Server 2025 domain controller and Windows 11 client have been deployed and integrated into the `adlab.local` domain. Active Directory administration, 100-user PowerShell provisioning, departmental security groups, and Group Policy configuration have been implemented and verified.

Remaining work includes asset classification, threat assessment, risk mitigation documentation, and final project documentation.

## 10. Project Evidence

Captured screenshots documenting infrastructure configuration, Active Directory administration, PowerShell user provisioning, departmental organization, security group membership, and Group Policy implementation and testing.

Organized the implementation and testing evidence in `screenshots/`.
