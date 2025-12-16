# ASSIGNMENT 6 – PART C  
PROCESS MANAGEMENT – HANDLING RUNNING PROCESSES

------------------------------------------------------------

## OBJECTIVE

To understand how a running Linux process behaves when:
1. A log file is cleared
2. A log file is deleted
3. Process priority is elevated

------------------------------------------------------------

## PRE-REQUISITE

A long running service (service1) must already be running.

------------------------------------------------------------

## CHECK SERVICE STATUS

Command:
./ProcessManager.sh -o status -a service1

Output:
Service 'service1' is RUNNING
  PID     : 24567
  Script  : /home/ubuntu/scripts/service1.sh
  Prio    : med

Screenshot:
![Service Running Status](screenshots/service-status-running.png)

------------------------------------------------------------

## SERVICE LOG VERIFICATION

Command:
tail -f ~/service1.log

Output:
Mon Sep 16 10:30:01 IST 2025: service1 is running
Mon Sep 16 10:30:06 IST 2025: service1 is running
Mon Sep 16 10:30:11 IST 2025: service1 is running

Screenshot:
![Service Log Running](screenshots/service-log-running.png)

------------------------------------------------------------

## STEP 1: CLEAR LOG FILE OF A RUNNING PROCESS

Command:
> ~/service1.log

Verification Command:
tail ~/service1.log

Output:
Mon Sep 16 10:31:01 IST 2025: service1 is running
Mon Sep 16 10:31:06 IST 2025: service1 is running

Screenshot:
![Clear Log File](screenshots/clear-log-file.png)

------------------------------------------------------------

## STEP 2: DELETE LOG FILE OF A RUNNING PROCESS (OPEN FILE DESCRIPTOR CASE)

This experiment demonstrates what happens when a log file is deleted
while the running process still holds the file descriptor open.

------------------------------------------------------------

### SERVICE USED

Service Script:
 /home/ubuntu/scripts/service1.sh

Log File:
 ~/service1.log

------------------------------------------------------------

### VERIFY LOG FILE IS BEING WRITTEN

Command:
tail ~/service1.log

Output:
Tue Dec 16 05:55:42 UTC 2025: service1 is running
Tue Dec 16 05:55:47 UTC 2025: service1 is running
Tue Dec 16 05:55:52 UTC 2025: service1 is running

Screenshot:
![Log File Before Deletion](screenshots/log-before-delete.png)

------------------------------------------------------------

### DELETE LOG FILE WHILE PROCESS IS RUNNING

Command:
rm ~/service1.log

------------------------------------------------------------

### VERIFY FILE IS DELETED

Command:
ls ~/service1.log

Output:
ls: cannot access '/home/ubuntu/service1.log': No such file or directory

Screenshot:
![Log File Deleted](screenshots/log-file-deleted.png)

------------------------------------------------------------

### VERIFY PROCESS IS STILL RUNNING

Command:
./ProcessManager.sh -o status -a service1

Output:
Service 'service1' is RUNNING
  PID     : <PID>
  Script  : /home/ubuntu/scripts/service1.sh
  Prio    : med

Screenshot:
![Service Running After Log Deletion](screenshots/service-running-after-delete.png)

------------------------------------------------------------

### VERIFY FILE DESCRIPTOR IS STILL OPEN

Command:
lsof -p <PID> | grep service1.log

Output:
service1.sh  <PID>  ubuntu  3w  REG  ... (deleted)

Screenshot:
![Open File Descriptor Deleted](screenshots/open-file-descriptor.png)

------------------------------------------------------------

### OBSERVATION

The log file was deleted from the filesystem.
The process continues running.
The process still writes to the open file descriptor.
The deleted file remains in memory and consumes disk space
until the process is stopped.

------------------------------------------------------------

### KEY LEARNING

Deleting a file does not stop a running process if the file descriptor
is still open. The file remains deleted from the filesystem but continues
to exist in memory until the process terminates.

------------------------------------------------------------


## STEP 3: ELEVATE PRIORITY OF A RUNNING PROCESS

Command:
sudo renice -10 -p 24567

Output:
24567 (process ID) old priority 0, new priority -10

Screenshot:
![Change Priority](screenshots/change-priority.png)

------------------------------------------------------------

## VERIFY UPDATED PRIORITY

Command:
ps -o pid,ni,comm -p 24567

Output:
PID   NI  COMMAND
24567 -10 service1.sh

Screenshot:
![Verify Priority](screenshots/verify-priority.png)

------------------------------------------------------------

## SUMMARY

Action                     Result
------------------------------------------------
Clear log file              Process continues and logs resume
Delete log file             Process continues but logs are lost
Increase priority           Process priority updated successfully

------------------------------------------------------------

## KEY LEARNINGS

- Clearing a log file does not affect a running process
- Deleting a log file does not stop a running process
- Running processes keep file descriptors open
- Process priority can be changed dynamically

------------------------------------------------------------

END OF ASSIGNMENT 6 – PART C
