# Linux Assignment 1.2

## Objective
In this assignment, a shell script utility (FileManager.sh) is created to manage directories and files using basic Linux commands only.

Note:
- sed command is NOT used
- No text editor is used for file content creation
- All operations are performed using the terminal

---

## Script Name
FileManager.sh

Make the script executable:
```bash
chmod +x FileManager.sh
```

---

## 1. Create a Directory

Command:
```bash
./FileManager.sh addDir /tmp dir1
```

Explanation:
Creates a directory named dir1 inside /tmp.

Screenshot:
![addDir](screenshots/addDir_dir1.png)

---

## 2. Create Another Directory

Command:
```bash
./FileManager.sh addDir /tmp dir2
```

Explanation:
Creates a directory named dir2 inside /tmp.


---

## 3. Create One More Directory

Command:
```bash
./FileManager.sh addDir /tmp dir3
```

Explanation:
Creates a directory named dir3 inside /tmp.

Screenshot:
![addDir dir3](screenshots/addDir_dir3.png)

---

## 4. List Only Files in a Directory

Command:
```bash
./FileManager.sh listFiles /tmp
```

Explanation:
Lists only files present in /tmp.

Screenshot:
![listFiles](screenshots/listFiles.png)

---

## 5. List Only Directories

Command:
```bash
./FileManager.sh listDirs /tmp
```

Explanation:
Lists only directories present inside /tmp.

Screenshot:
![listDirs](screenshots/listDirs.png)

---

## 6. List All Files and Directories

Command:
```bash
./FileManager.sh listAll /tmp
```

Explanation:
Lists all files and directories including hidden files.

Screenshot:
![listAll](screenshots/listAll.png)

---

## 7. Delete a Directory

Command:
```bash
./FileManager.sh deleteDir /tmp dir3
```

Explanation:
Deletes the directory dir3 from /tmp.

Screenshot:
![deleteDir](screenshots/deleteDir_dir3.png)

---

## 8. Create an Empty File

Command:
```bash
./FileManager.sh addFile /tmp/dir1 file1.txt
```

Explanation:
Creates an empty file inside /tmp/dir1.

Screenshot:
![addFileEmpty](screenshots/addFile_empty.png)

---

## 9. Create a File With Initial Content

Command:
```bash
./FileManager.sh addFile /tmp/dir1 file1.txt "Initial Content"
```

Explanation:
Creates a file and writes initial content.

Screenshot:
![addFileContent](screenshots/addFile_with_content.png)

---

## 10. Add Content to File (Append)

Command:
```bash
./FileManager.sh addContentToFile /tmp/dir1 file1.txt "Additional Content"
```

Explanation:
Appends content to the file.

Screenshot:
![appendContent](screenshots/addContentToFile.png)

---

## 11. Add Content at the Beginning of the File

Command:
```bash
./FileManager.sh addContentToFileBegining /tmp/dir1 file1.txt "Beginning Content"
```

Explanation:
Adds content at the beginning of the file.

Screenshot:
![addBeginning](screenshots/addContentToBeginning.png)

---

## 12. Display Top N Lines of a File

Command:
```bash
./FileManager.sh showFileBeginingContent /tmp/dir1 file1.txt 5
```

Explanation:
Displays the first 5 lines of the file.

Screenshot:
![topLines](screenshots/showTopLines.png)

---

## 13. Display Last N Lines of a File

Command:
```bash
./FileManager.sh showFileEndContent /tmp/dir1 file1.txt 5
```

Explanation:
Displays the last 5 lines of the file.

Screenshot:
![bottomLines](screenshots/showBottomLines.png)

---

## 14. Display Content at a Specific Line Number

Command:
```bash
./FileManager.sh showFileContentAtLine /tmp/dir1 file1.txt 10
```

Explanation:
Displays content at line number 10.

Screenshot:
![specificLine](screenshots/showSpecificLine.png)

---

## 15. Display Content for a Line Range

Command:
```bash
./FileManager.sh showFileContentForLineRange /tmp/dir1 file1.txt 5 10
```

Explanation:
Displays content from line 5 to line 10.

Screenshot:
![lineRange](screenshots/showLineRange.png)

---

## 16. Move a File

Command:
```bash
./FileManager.sh moveFile /tmp/dir1/file1.txt /tmp/dir2/
```

Explanation:
Moves the file from one directory to another.

Screenshot:
![moveFile](screenshots/moveFile.png)

---

## 17. Copy a File

Command:
```bash
./FileManager.sh copyFile /tmp/dir2/file1.txt /tmp/dir1/
```

Explanation:
Copies the file to another directory.

Screenshot:
![copyFile](screenshots/copyFile.png)

---

## 18. Clear File Content

Command:
```bash
./FileManager.sh clearFileContent /tmp/dir1 file3.txt
```

Explanation:
Clears the content of the file.

Screenshot:
![clearFile](screenshots/clearFile.png)

---

## 19. Delete a File

Command:
```bash
./FileManager.sh deleteFile /tmp/dir1 file2.txt
```

Explanation:
Deletes the file permanently.

Screenshot:
![deleteFile](screenshots/deleteFile.png)

---

## Conclusion
This assignment demonstrates directory and file management using a shell script and basic Linux commands.

End of Assignment 1.2
