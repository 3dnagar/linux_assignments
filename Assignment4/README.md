# Linux Assignment 4 – otssh Utility

## Objective
In this assignment, a shell utility named **otssh** is created to manage SSH connections easily using a single command.

The utility allows users to:
- Add SSH connections
- List SSH connections
- Update SSH connections
- Delete SSH connections
- Connect to servers using saved configurations

All SSH configurations are managed using the `~/.ssh/config` file.

---

## Script Name
otssh

Make the script executable:
```bash
chmod +x otssh
```


---

## Features Implemented
- Add SSH connection
- List SSH connections
- List SSH connections with details
- Update SSH connection
- Delete SSH connection
- Connect to server using saved details
- Supports custom port and identity file

---

## 1. Add SSH Connection (Default Settings)

Command:
```bash
./otssh -a -n server1 -h 192.168.21.30 -u kirti
```

Explanation:
Adds an SSH connection named `server1` with default port 22.

Screenshot:
![add server1](screenshots/add-server1.png)

---

## 2. Add SSH Connection With Custom Port

Command:
```bash
./otssh -a -n server2 -h 192.168.42.34 -u kirti -p 2022
```

Explanation:
Adds SSH connection `server2` using port 2022.

Screenshot:
![add server2](screenshots/add-server2.png)

---

## 3. Add SSH Connection With Port and Identity File

Command:
```bash
./otssh -a -n server3 -h 192.168.46.34 -u ubuntu -p 2022 -i ~/.ssh/server3.pem
```

Explanation:
Adds SSH connection using key-based authentication.

Screenshot:
![add server3](screenshots/add-server3.png)

---

## 4. List SSH Connections (Names Only)

Command:
```bash
./otssh ls
```

Output:
```
server1
server2
server3
```

Screenshot:
![list servers](screenshots/list.png)

---

## 5. List SSH Connections With Details

Command:
```bash
./otssh ls -d
```

Output:
```
server1: ssh kirti@server1
server2: ssh -p 2022 kirti@server2
server3: ssh -i ~/.ssh/server3.pem -p 2022 ubuntu@server3
```

Screenshot:
![list detailed](screenshots/list-detailed.png)

---

## 6. Update SSH Connection – server1

Command:
```bash
./otssh -U -n server1 -h server1 -u user1
```

Explanation:
Updates username for `server1`.

Screenshot:
![update server1](screenshots/update-server1.png)

---

## 7. Update SSH Connection – server2

Command:
```bash
./otssh -U -n server2 -h server2 -u user2 -p 2022
```

Explanation:
Updates username and port for `server2`.

Screenshot:
![update server2](screenshots/update-server2.png)

---

---

## 8. Delete SSH Connection – server1

Command:
```bash
./otssh rm server1
```

Explanation:
Deletes SSH connection `server1`.

Screenshot:
![delete server1](screenshots/delete-server1.png)

---

## 9. Delete SSH Connection – server2

Command:
```bash
./otssh rm server2
```

Explanation:
Deletes SSH connection `server2`.

Screenshot:
![delete server2](screenshots/delete-server2.png)

---


---

## 10. Connect to Non-Existing Server

Command:
```bash
./otssh server1
```

Output:
```
[ERROR]: Server information is not available, please add server first
```

Screenshot:
![connect error](screenshots/connect-error.png)

---

## 11. Connect to Existing Server

Command:
```bash
./otssh server3
```

Output:
```
Connecting to server3 on 2022 port as ubuntu via ~/.ssh/server3.pem key
```

Screenshot:
![connect server3](screenshots/connect-server3.png)

---

## Assignment Constraints Followed
- ✔ Uses Bash scripting only
- ✔ Uses ~/.ssh/config for storage
- ✔ Supports key-based authentication
- ✔ Clean add, update, delete operations
- ✔ No manual editing of config file

---

## Conclusion
This assignment demonstrates how a custom shell utility can simplify SSH connection management by abstracting repetitive SSH command usage into a single reusable tool.

End of Assignment 4
