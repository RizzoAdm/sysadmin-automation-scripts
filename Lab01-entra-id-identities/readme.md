# Lab 01 – Manage Microsoft Entra ID Identities
link: https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_01-Manage_Entra_ID_Identities.html

## Goal
Create users and groups in Microsoft Entra ID.

## What I did
1. Created users: Ana Silva (ana.silva@rizzolearn.onmicrosoft.com), Bruno Costa (bruno.costa@rizzolearn.onmicrosoft.com), az104-user1, as well as I have invited me with my personal email (not showing here for security purposes)
![alt text](screenshots/create-users.png)

2. Created security group: grp-marketing and IT Lab Administrators
![alt text](screenshots/groups.png)
![alt text](screenshots/it-lab-administrators.png)

## Issues & fixes
- Dynamic groups returned 401: they require Entra ID P1.

## CLI / PowerShell
Powershell command to create a new group called IT Admins:
New-AzADGroup -DisplayName "IT Admins" -MailNickname "ITAdmins" -SecurityEnabled

Similarly, the bash command is:
az ad group create --display-name "IT Admins" --mail-nickname "ITAdmins"




## Key takeaways
- A tenant is a specific instance of MS Entra ID containing accounts and groups. In this case, I am using the tenant Rizzo Learn.
- Security groups are used to give group members access to applications, resources and assign licenses. Group members can be users, devices, service principals, and other groups. They are the group type used for RBAC and license assignment.
- Microsoft 365 groups are used for collaboration, giving members access to a shared mailbox, calendar, files, SharePoint site, and so on. Group members can only be users. M365 group does not nest other groups. Members can only be users (including guests).
- Several options are provided after the P1 or P2 licence is assigned. Dynamic membership rules (e.g. user.department -eq "Marketing") require Microsoft Entra ID P1. The Free tier returned a 401 error.