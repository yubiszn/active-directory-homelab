# Active Directory User Provisioning
# Domain: adlab.local

Import-Module ActiveDirectory

# Import employee records from CSV
$Employees = Import-Csv "$PSScriptRoot\..\data\sample-employees.csv"

# Department OU and security group mappings
$Departments = @{
    "IT" = @{
        OU = "OU=IT,OU=Users,OU=USA,DC=adlab,DC=local"
        Group = "GG_IT_Users"
    }
    "HR" = @{
        OU = "OU=HR,OU=Users,OU=USA,DC=adlab,DC=local"
        Group = "GG_HR_Users"
    }
    "Accounting" = @{
        OU = "OU=Accounting,OU=Users,OU=USA,DC=adlab,DC=local"
        Group = "GG_Accounting_Users"
    }
    "Engineering" = @{
        OU = "OU=Engineering,OU=Users,OU=USA,DC=adlab,DC=local"
        Group = "GG_Engineering_Users"
    }
}

# Set a temporary password for the new accounts
$Password = Read-Host "Enter a temporary password for the new users" -AsSecureString

foreach ($Employee in $Employees) {

    $Department = $Departments[$Employee.Department]

    # Skip accounts that already exist
    if (Get-ADUser -Filter "SamAccountName -eq '$($Employee.Username)'") {
        Write-Host "User already exists: $($Employee.Username)"
        continue
    }

    # Create the Active Directory user
    New-ADUser `
        -Name "$($Employee.FirstName) $($Employee.LastName)" `
        -GivenName $Employee.FirstName `
        -Surname $Employee.LastName `
        -SamAccountName $Employee.Username `
        -UserPrincipalName "$($Employee.Username)@adlab.local" `
        -Department $Employee.Department `
        -Title $Employee.JobTitle `
        -Path $Department.OU `
        -AccountPassword $Password `
        -Enabled $true `
        -ChangePasswordAtLogon $true

    # Add user to the department security group
    Add-ADGroupMember -Identity $Department.Group -Members $Employee.Username

    Write-Host "Created user: $($Employee.Username)"
}

Write-Host "User provisioning completed."
