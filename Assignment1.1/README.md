# Linux Assignment 1.1

## Objective
In this assignment, Linux commands are used to perform directory creation, file handling, redirection, pipes, and listing operations using only the terminal.

Note:
- sed command is not used
- No text editor is used for file content creation (except nano only for README)

---

## 1. Check Current Working Directory

Command:
pwd

Explanation:
Displays the absolute path of the current working directory.

Screenshot:
![pwd output](screenshots/pwd.png)

---

## 2. Create "linux" Directory in Current Directory

Command:
mkdir linux

Explanation:
Creates a directory named "linux" in the current working directory.

Screenshot:
![mkdir linux](screenshots/mkdir-linux.png)

---

## 3. Create "Assignment-01" Inside "linux" Directory

Command:
mkdir linux/Assignment-01

Explanation:
Creates a directory named Assignment-01 inside the linux directory.

Screenshot:
![assignment dir](screenshots/mkdir-assignment.png)

---

## 4. Create "/tmp/dir1" Without Changing Present Directory

Command:
mkdir /tmp/dir1

Explanation:
Uses an absolute path to create dir1 inside /tmp without changing the current directory.

Screenshot:
![dir1](screenshots/tmp-dir1.png)

---

## 5. Create dir2 and dir3 Using a Single Command

Command:
mkdir -p /tmp/dir1/{dir2,dir3}

Directory Structure:
/tmp
 └── dir1
     ├── dir2
     └── dir3

Explanation:
Brace expansion is used to create multiple directories in one command.

Screenshot:
![directory structure](screenshots/dir-structure.png)

---

## 6. Delete dir3

Command:
rmdir /tmp/dir1/dir3

Explanation:
Deletes the empty directory dir3.

Screenshot:
![delete dir3](screenshots/delete-dir3.png)

---

## 7. Create an Empty File With First Name in /tmp

Command:
touch /tmp/Deepak

Explanation:
Creates an empty file named Deepak in /tmp directory.

Screenshot:
![touch file](screenshots/touch-deepak.png)

---

## 8. Add Content to File Without Using Any Editor

Add first line:
echo "This is my first line" > /tmp/Deepak

Append second line:
echo "this is a additional content" >> /tmp/Deepak

Explanation:
">" overwrites file content.
">>" appends content without overwriting.

Screenshot:
![file content](screenshots/deepak-content.png)

---

## 9. Create File With Last Name and Content

Command:
echo "nagar is my last name" > /tmp/nagar

Explanation:
Creates file "nagar" and writes content using redirection.

Screenshot:
![last name file](screenshots/nagar-create.png)

---

## 10. Add a Line at the Beginning of the File

Command:
echo "this is line at the beginning" | cat - /tmp/nagar > /tmp/temp && mv /tmp/temp /tmp/nagar

Explanation:
Prepends a line by combining echo and cat, then replaces the original file.

Screenshot:
![prepend line](screenshots/prepend-line.png)

---

## 11. Add 8–10 More Lines to the Same File

Command:
cat >> /tmp/nagar

Explanation:
Allows manual addition of multiple lines.
Press CTRL + D to save.

Screenshot:
![append lines](screenshots/append-lines.png)

---

## 12. Display Specific Lines From the File

Top 5 lines:
head -n 5 /tmp/nagar

Bottom 2 lines:
tail -n 2 /tmp/nagar

Only 6th line:
head -n 6 /tmp/nagar | tail -n 1

Lines 3 to 8:
head -n 8 /tmp/nagar | tail -n 6

Screenshot:
![head tail](screenshots/head-tail.png)

---

## 13. List Content of /tmp Directory

List all content (including hidden files):
ls -a /tmp

List only files:
ls -1p /tmp | grep -v /

List only directories:
ls -d /tmp/*/

Screenshot:
![ls tmp](screenshots/ls-tmp.png)

---

## 14. Copy "last-name" File to /tmp/dir2

Command:
cp /tmp/nagar /tmp/dir2/

Explanation:
Copies the file with the same name.

Screenshot:
![copy file](screenshots/copy-file.png)

---

## 15. Copy Again With a Different Name

Command:
cp /tmp/nagar /tmp/dir2/nagar.copy

Explanation:
Copies the file with a new name.

Screenshot:
![copy rename](screenshots/copy-rename.png)

---

## 16. Rename the "first-name" File

Command:
mv /tmp/Deepak /tmp/Deepak_renamed

Explanation:
Renames the file at the same location.

Screenshot:
![rename file](screenshots/rename-file.png)

---

## 17. Move "last-name" File to /tmp/dir1

Command:
mv /tmp/nagar /tmp/dir1/

Explanation:
Moves the file from /tmp to /tmp/dir1.

Screenshot:
![move file](screenshots/move-file.png)

---

## 18. Clear Content of "/tmp/dir2/nagar.copy"

Command:
> /tmp/dir2/nagar.copy

Explanation:
Clears the file completely without even an empty line.

Screenshot:
![clear file](screenshots/clear-file.png)

---

## 19. Delete the File

Command:
rm /tmp/dir2/nagar.copy

Explanation:
Deletes the file permanently.

Screenshot:
![delete file](screenshots/delete-file.png)

---

End of Assignment 1.1
