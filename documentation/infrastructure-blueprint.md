# Infrastructure Blueprint
## Active Directory & Enterprise Identity Security Lab

## 1. Infrastructure Overview

This document outlines the architecture of a simulated enterprise Windows environment built using Oracle VirtualBox, Windows Server 2025, and Windows 11.

The infrastructure provides a controlled environment for implementing and testing enterprise directory services, centralized authentication, identity management, network services, and security controls.

The environment consists of a Windows Server 2025 domain controller and a Windows 11 client workstation operating within a virtualized lab environment.

## 2. Virtualization Environment

| Component | Configuration |
|---|---|
| Virtualization Platform | Oracle VirtualBox 7.2.22 |
| Host Operating System | Windows 11 |
| Server Operating System | Windows Server 2025 Standard Evaluation |
| Client Operating System | Windows 11 Pro |
| Virtualization Type | Hardware-assisted virtualization |

## 3. Virtual Machine Architecture

The lab consists of two primary virtual machines.

### 3.1 Domain Controller — ADServer

| Component | Configuration |
|---|---|
| Hostname | ADServer |
| Operating System | Windows Server 2025 Standard Evaluation |
| Primary Role | Active Directory Domain Controller |
| Directory Services | Active Directory Domain Services (AD DS) |
| Domain | adlab.local |
| Additional Services | DNS |

**Responsibilities:**
- Provide centralized directory services.
- Authenticate domain users and computers.
- Maintain Active Directory objects and directory information.
- Provide DNS services for domain name resolution.
- Centrally manage users, groups, and security policies.

### 3.2 Client Workstation — ADClient

| Component | Configuration |
|---|---|
| Virtual Machine Name | Client |
| Hostname | ADClient |
| Operating System | Windows 11 Pro |
| Primary Role | Domain-joined client workstation |
| Domain | adlab.local |

**Responsibilities:**
- Connect to the Active Directory domain.
- Authenticate using domain accounts.
- Receive centralized Group Policy configurations.
- Access authorized network resources.
- Provide a workstation for testing authentication and access controls.

## 4. Active Directory Architecture

The Active Directory environment uses the following domain:

| Component | Configuration |
|---|---|
| Domain Name | adlab.local |
| Domain Controller | ADServer |
| Directory Service | Active Directory Domain Services |
| Authentication Protocol | Kerberos |
| Name Resolution | DNS |

The domain provides centralized identity and access management for the simulated organization.

The Active Directory structure includes departmental Organizational Units, user accounts, and security groups.

```text
adlab.local
└── USA
    ├── Users
    │   ├── IT
    │   ├── HR
    │   ├── Accounting
    │   └── Engineering
    ├── Groups
    └── Computers
```

PowerShell was used to provision 100 fictional employee accounts and assign them to their respective departmental OUs and security groups.

## 5. Network Architecture

The virtual machines operate within a VirtualBox NAT Network configured to support communication between the domain controller and client workstation.

| Component | Configuration |
|---|---|
| Virtual Network | ADLab-Network |
| Network Type | NAT Network |
| Network Address | 10.0.2.0/24 |
| Domain Controller | ADServer |
| Client Workstation | ADClient |
| Name Resolution | DNS provided by ADServer |

### 5.1 IP Addressing

| Setting | ADServer | ADClient |
|---|---|---|
| IPv4 Address | 10.0.2.15 | 10.0.2.3 |
| Subnet Mask | 255.255.255.0 | 255.255.255.0 |
| Default Gateway | 10.0.2.2 | DHCP assigned |
| Preferred DNS | 127.0.0.1 | 10.0.2.15 |
| IP Assignment | Static | DHCP |

### 5.2 Network Configuration

- Configured the ADServer with a static IPv4 address.
- Configured the client to obtain its IP address through DHCP.
- Configured ADServer as the client's preferred DNS server.
- Verified network connectivity between both virtual machines.
- Tested domain name resolution and domain controller SRV records.
- Successfully joined the client workstation to adlab.local.

## 6. Infrastructure Architecture Diagram

```text
              VirtualBox Environment
                       |
              ADLab-Network
                       |
             +---------+---------+
             |                   |
          ADServer             ADClient
      Windows Server 2025    Windows 11 Pro
             |                   |
          AD DS                  |
           DNS                   |
             |                   |
             +---- adlab.local --+
                       |
             Centralized Identity
                & Authentication
```

## 7. Implementation Status

### Completed

- Deployed Windows Server 2025 and Windows 11 virtual machines.
- Installed AD DS and DNS and promoted ADServer to a domain controller.
- Created the adlab.local domain and departmental OU structure.
- Configured network connectivity and joined the client to the domain.
- Created departmental security groups and configured Group Policy.
- Provisioned 100 fictional employee accounts using PowerShell.
- Verified user counts, OU organization, and group membership.

### Planned

- Complete asset classification and inventory documentation.
- Complete threat assessment and risk mitigation documentation.
- Finalize infrastructure testing and project documentation.

## 8. Scope and Limitations

This infrastructure is an isolated educational homelab designed to simulate selected enterprise Windows infrastructure and identity security practices.

All employee accounts and organizational information are fictional. The environment is intended for technical learning, experimentation, and professional portfolio demonstration rather than production deployment.

## 9. Project Evidence

Captured screenshots documenting virtual machine configuration, Active Directory architecture, network connectivity, PowerShell user provisioning, and Group Policy implementation.

Organized the implementation and testing evidence in `screenshots/`.
