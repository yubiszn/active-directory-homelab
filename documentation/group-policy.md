# Group Policy Configuration

## Overview

Configured Group Policy within the `adlab.local` domain to strengthen account security, standardize workstation settings, manage department resources, and restrict unauthorized access to selected system features.

Created and configured six Group Policy Objects (GPOs):

1. Password Policy
2. Account Lockout Policy
3. Drive Mapping
4. Desktop Wallpaper
5. Restrict Control Panel
6. Disable USB Storage

## 1. Password Policy

Configured password settings to strengthen domain account security.

The policy included:

- Minimum password length (12 characters)
- Password complexity requirements
- Maximum password age (90 days)

**GPO location:** `adlab.local` → `USA` → `Computers` OU.

## 2. Account Lockout Policy

Configured account lockout settings to help protect domain accounts against repeated invalid logon attempts.

The policy included:

- Account lockout threshold (3 invalid attempts)
- Account lockout duration
- Reset account lockout counter

**GPO location:** [Document the actual linked OU after confirming it.]

## 3. Drive Mapping

Configured department-based drive mapping to provide users with access to shared resources associated with their department.

Created shared folders for the following departments:

- IT
- HR
- Engineering
- Accounting

Configured folder sharing and access permissions, then created a GPO to automatically map the appropriate department drive when users signed in.

**Target OUs:** IT, HR, Engineering, and Accounting.

## 4. Desktop Wallpaper

Configured a desktop wallpaper policy to standardize the appearance of domain-user workstations.

- Selected a wallpaper image for the lab.
- Configured the desktop wallpaper setting through Group Policy.
- Applied the policy to domain users' desktops.

**Target OUs:** IT, HR, Engineering, and Accounting.

## 5. Restrict Control Panel

Configured a user restriction policy to prevent standard domain users from accessing Control Panel and Windows PC Settings.

- Enabled the policy that prohibits access to Control Panel and PC Settings.
- Applied the restriction to standard domain users.

**Target OUs:** IT, HR, Engineering, and Accounting.

## 6. Disable USB Storage

Configured removable-storage restrictions to prevent USB storage devices from being used on domain workstations.

- Configured removable-storage access settings.
- Enabled the restriction on USB storage devices.

**Target computer:** `ADClient`.

## 7. Group Policy Verification

Used the following commands on the Windows 11 client to refresh Group Policy and review the applied policies.

```powershell
gpupdate /force
gpresult /r
```

- `gpupdate /force` refreshed Group Policy settings.
- `gpresult /r` displayed the applied Group Policy Objects and policy information.

Validated the policies through the following tests:

| **GPO** | **Validation** |
| --- | --- |
| Password Policy | Pending testing. |
| Account Lockout Policy | Pending testing. |
| Drive Mapping | Pending testing. |
| Desktop Wallpaper | Pending testing. |
| Restrict Control Panel | Confirmed restriction when a standard domain user attempted to access Control Panel. |
| Disable USB Storage | Pending testing. |

## 8. Project Evidence

Captured screenshots of the Group Policy configurations, policy application, and client-side testing.

Configuration evidence was organized in `screenshots/group-policy/`, while client testing evidence was organized in `screenshots/testing/`.

## 9. Documentation

Documented the Group Policy configuration, policy settings, target locations, and validation procedures as part of the Active Directory homelab project.
