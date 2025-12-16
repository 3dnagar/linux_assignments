# Linux Assignment 6 – Part B (ProcessManager Utility)

## Objective
In this assignment, a **ProcessManager utility (`ProcessManager.sh`)** is created to manage long-running processes as **daemon-like services**.

The utility supports:
- Registering a service (script path + alias)
- Starting a service as a daemon
- Checking service status
- Stopping (killing) a service
- Changing service priority
- Listing registered services
- Viewing detailed service information

Service metadata is stored locally in:
```
~/.process_manager.db
```

---

## Script Name
ProcessManager.sh

Make the script executable:
```bash
chmod +x ProcessManager.sh
```

---

## Usage Format
```bash
./ProcessManager.sh -o <operation> [options]
```

---

## 1. Register a Service

Command:
```bash
./ProcessManager.sh -o register -s /home/ubuntu/scripts/service1.sh -a service1
```

Explanation:
Registers a script as a service with an alias.  
The service is **not started yet**.

Screenshot:
![register-service](screenshots/register-service.png)

---

## 2. Start a Service

Command:
```bash
./ProcessManager.sh -o start -a service1
```

Explanation:
Starts the registered service as a **background daemon** using `nohup` and stores its PID.

Screenshot:
![start-service](screenshots/start-service.png)

---

## 3. Check Status of a Service

Command:
```bash
./ProcessManager.sh -o status -a service1
```

Explanation:
Shows whether the service is **RUNNING or NOT running**, along with PID, script path, and priority.

Screenshot:
![status-service](screenshots/status-service.png)

---

## 4. Stop (Kill) a Service

Command:
```bash
./ProcessManager.sh -o kill -a service1
```

Explanation:
Stops the running service by killing its PID and updates the database.

Screenshot:
![kill-service](screenshots/kill-service.png)

---

## 5. Change Priority of a Service

Command:
```bash
./ProcessManager.sh -o priority -p high -a service1
```

Available priorities:
- `low`  → nice = 10
- `med`  → nice = 0
- `high` → nice = -10

Explanation:
Changes the **CPU scheduling priority** of the running service.

Screenshot:
![change-priority](screenshots/change-priority.png)

---

## 6. List All Registered Services

Command:
```bash
./ProcessManager.sh -o list
```

Output:
```
service2
service1
service3
```

Explanation:
Lists all services registered in the ProcessManager database.

Screenshot:
![list-services](screenshots/list-services.png)

---

## 7. View Details of All Services (Top)

Command:
```bash
./ProcessManager.sh -o top
```

Output:
```
alias, PID, State, Priority, Script
service1, 2345, R, high, /home/ubuntu/scripts/service1.sh
service2, , not-running, med, /home/ubuntu/scripts/service2.sh
```

Explanation:
Displays detailed information of **all registered services**, including:
- Alias
- PID
- State
- Priority
- Script path

Screenshot:
![top-all](screenshots/top-all.png)

---

## 8. View Details of a Specific Service

Command:
```bash
./ProcessManager.sh -o top -a service1
```

Explanation:
Displays detailed information for **only the specified service**.

Screenshot:
![top-single](screenshots/top-single.png)

---


## Assignment Constraints Followed
- ✔ Bash scripting only
- ✔ Uses `nohup`, `ps`, `kill`, `renice`
- ✔ Persistent storage via local DB file
- ✔ Supports daemon-style execution
- ✔ Priority management implemented
- ✔ Clean CLI-based service control

---

## Conclusion
This assignment demonstrates how a **custom process/service manager** can be implemented in Linux using shell scripting to simulate daemon management, priority handling, and service monitoring.

End of Assignment 6 – Part B
