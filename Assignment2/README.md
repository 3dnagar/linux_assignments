# Linux Assignment – UserManager Utility

## Objective
In this assignment, a shell script utility (`UserManager.sh`) is created to **simulate user and team (group) management** using Linux user and group commands.

The utility enforces specific **permission and access constraints** for users, teams, and shared directories.

Note:
- Script must be run with root privileges
- Only Linux commands are used
- No manual editing of system files
- All operations are performed via terminal

---

## Script Name
UserManager.sh

Make the script executable:
```bash
chmod +x UserManager.sh
```

---

## Permission & Access Rules Implemented

1. User has **read, write, execute** access to their home directory  
2. Same team members have **read & execute** access to each other’s home directories  
3. Others have **execute-only** access to user home directories  
4. Each user home directory contains:
   - `team` → full access for same team
   - `ninja` → full access for all NinjaTeam members

---

## 1. Create a Team (Group)

Command:
```bash
./UserManager.sh addTeam amigo
```

Explanation:
Creates a new team (group) named `amigo`.  
Also ensures the common `NinjaTeam` group exists.

Screenshot:
![addTeam amigo](screenshots/addTeam-amigo.png)

---

## 2. Create Another Team

Command:
```bash
./UserManager.sh addTeam unixkings
```

Explanation:
Creates another team named `unixkings`.

Screenshot:
![addTeam unixkings](screenshots/addTeam-unixkings.png)

---

## 3. Add User to a Team

Command:
```bash
./UserManager.sh addUser Rakesh amigo
```

Explanation:
Creates user `Rakesh` with:
- Primary group: `amigo`
- Secondary group: `NinjaTeam`
- Home directory: `/home/Rakesh`
- Shared directories: `team`, `ninja`

Screenshot:
![addUser Rakesh](screenshots/addUser-Rakesh.png)

---

## 4. Add Another User to a Different Team

Command:
```bash
./UserManager.sh addUser Sandeep unixkings
```

Explanation:
Creates user `Sandeep` under team `unixkings` with required permissions.

Screenshot:
![addUser Sandeep](screenshots/addUser-Sandeep.png)

---

## Resultant Directory Structure

```
/home
 ├── Rakesh
 │   ├── team
 │   └── ninja
 └── Sandeep
     ├── team
     └── ninja
```

Screenshot:
![home structure](screenshots/home-structure.png)

---

## 5. Change User Password

Command:
```bash
./UserManager.sh changePasswd Rakesh
```

Explanation:
Allows changing the password of user `Rakesh`.

Screenshot:
![change password](screenshots/changePasswd.png)

---

## 6. Change User Shell

Command:
```bash
./UserManager.sh changeShell Rakesh /bin/bash
```

Explanation:
Changes login shell of user `Rakesh` to `/bin/bash`.

Screenshot:
![change shell](screenshots/changeShell.png)

---

## 7. List Users

Command:
```bash
./UserManager.sh ls User
```

Explanation:
Lists users from the system.

Screenshot:
![list users](screenshots/list-users.png)

---

## 8. List Teams (Groups)

Command:
```bash
./UserManager.sh ls Team
```

Explanation:
Lists groups (teams) from the system.

Screenshot:
![list teams](screenshots/list-teams.png)

---

## 9. Delete a User

Command:
```bash
./UserManager.sh delUser Rakesh
```

Explanation:
Deletes user `Rakesh` along with the home directory.

Screenshot:
![delete user](screenshots/delUser.png)

---

## 10. Delete a Team

Command:
```bash
./UserManager.sh delTeam amigo
```

Explanation:
Deletes the team `amigo`.  
Fails if the group is still a primary group for any user.

Screenshot:
![delete team](screenshots/delTeam.png)

---

## Assignment Constraints Followed

- ✔ Root privilege validation implemented
- ✔ Proper permission model enforced
- ✔ Group-based access control
- ✔ No manual system file edits
- ✔ Terminal-only operations

---

## Conclusion
This assignment successfully demonstrates **Linux user and group management**, permission handling, and shared access control using a structured shell script utility.

End of Assignment – UserManager Utility
