# Linux Assignment 6 – Process Management Utility

## Objective
In this assignment, a shell script utility (`otProcessManager`) is created to **manage and analyze Linux processes**.

The utility helps in:
- Finding top processes by CPU or memory
- Killing processes based on priority or name/PID
- Finding running duration of processes
- Listing orphan and zombie processes
- Listing processes waiting for resources

---

## Script Name
otProcessManager

Make the script executable:
```bash
chmod +x otProcessManager
```

---

## Usage
```bash
./otProcessManager <command> [arguments]
```

---

## 1. List Top N Processes by Memory Usage

Command:
```bash
./otProcessManager.sh topProcess 5 memory
```

Explanation:
Lists the top 5 processes consuming the highest memory.

Screenshot:
![top-memory](screenshots/top-memory.png)

---

## 2. List Top N Processes by CPU Usage

Command:
```bash
./otProcessManager.sh topProcess 10 cpu
```

Explanation:
Lists the top 10 processes consuming the highest CPU.

Screenshot:
![top-cpu](screenshots/top-cpu.png)

---

## 3. Kill Process With Least Priority

Command:
```bash
./otProcessManager.sh killLeastPriorityProcess
```

Explanation:
Finds the process with the **lowest priority (highest nice value)** and kills it.

Screenshot:
![kill-least-priority](screenshots/kill-least-priority.png)

---

## 4. Show Running Duration of a Process (By PID)

Command:
```bash
./otProcessManager.sh RunningDurationProcess 1234
```

Explanation:
Displays the running duration (elapsed time) of the process with given PID.

Screenshot:
![running-duration-pid](screenshots/running-duration-pid.png)

---

## 5. Show Running Duration of a Process (By Name)

Command:
```bash
./otProcessManager.sh RunningDurationProcess bash
```

Explanation:
Displays the running duration of all processes with the given name.

Screenshot:
![running-duration-name](screenshots/running-duration-name.png)

---

## 6. List Orphan Processes

Command:
```bash
./otProcessManager.sh listOrphanProcess
```

Explanation:
Lists orphan processes whose **parent process ID (PPID) is 1**.

Screenshot:
![orphan-process](screenshots/orphan-process.png)

---

## 7. List Zombie Processes

Command:
```bash
./otProcessManager.sh listZoombieProcess
```

Explanation:
Lists zombie processes (process state contains `Z`).

Screenshot:
![zombie-process](screenshots/zombie-process.png)

---

## 8. Kill Process by PID

Command:
```bash
./otProcessManager.sh killProcess 2345
```

Explanation:
Kills the process with the specified PID.

Screenshot:
![kill-pid](screenshots/kill-pid.png)

---

## 9. Kill Process by Name

Command:
```bash
./otProcessManager.sh killProcess firefox
```

Explanation:
Kills all processes matching the given name.

---

## 10. List Processes Waiting for Resources

Command:
```bash
./otProcessManager.sh ListWaitingProcess
```

Explanation:
Lists processes in **D (uninterruptible sleep)** state, waiting for resources like disk or I/O.


---

---

## Assignment Constraints Followed
- ✔ Bash scripting only
- ✔ Uses `ps`, `awk`, `kill`, `pkill`
- ✔ Supports PID and process name
- ✔ Terminal-based process management

---

## Conclusion
This assignment demonstrates **Linux process management concepts** such as CPU/memory monitoring, priority handling, orphan and zombie detection, and process termination using a custom shell utility.

End of Assignment 6
