# Linux Assignment – Part B (otTextEditor Utility)

## Objective
In this assignment, a **text editor utility (`otTextEditor`)** is created using **shell scripting and basic Linux tools**.

The utility allows editing text files **without opening any editor**, using command-line arguments.

---

## Script Name
otTextEditor

Make the script executable:
```bash
chmod +x otTextEditor
```

---

## Usage
```bash
./otTextEditor <command> <file> [arguments]
```

---

## Supported Commands & Features

### 1. Add a Line at the Top of File

Command:
```bash
./otTextEditor addLineTop notes.txt This is a new top line
```

Explanation:
Inserts a line at the **first line** of the file.

Screenshot:
![addLineTop](screenshots/addLineTop.png)

---

### 2. Add a Line at the Bottom of File

Command:
```bash
./otTextEditor addLineBottom notes.txt This is a new bottom line
```

Explanation:
Appends a line at the **end of the file**.

Screenshot:
![addLineBottom](screenshots/addLineBottom.png)

---

### 3. Add a Line at a Specific Line Number

Command:
```bash
./otTextEditor addLineAt notes.txt 3 Inserted before line 3
```

Explanation:
Inserts a line **before the given line number**.

Screenshot:
![addLineAt](screenshots/addLineAt.png)

---

### 4. Replace First Occurrence of a Word

Command:
```bash
./otTextEditor updateFirstWord notes.txt Linux Windows
```

Explanation:
Replaces **only the first occurrence** of the word in the file.

Screenshot:
![updateFirstWord](screenshots/updateFirstWord.png)

---

### 5. Replace All Occurrences of a Word

Command:
```bash
./otTextEditor updateAllWords notes.txt Linux Windows
```

Explanation:
Replaces **all occurrences** of a word in the file.

Screenshot:
![updateAllWords](screenshots/updateAllWords.png)

---

### 6. Insert a Word Between Two Words

Command:
```bash
./otTextEditor.sh insertWord notes.txt Temporary data Module
```

Explanation:
Inserts the given word **between word1 and word2**.

Screenshot:
![insertWord](screenshots/insertWord.png)

---

### 7. Delete a Line by Line Number

Command:
```bash
./otTextEditor deleteLine notes.txt 5
```

Explanation:
Deletes the specified line number from the file.

Screenshot:
![deleteLine](screenshots/deleteLine.png)

---

### 8. Delete a Line Only If It Contains a Word

Command:
```bash
./otTextEditor.sh deleteLine notes.txt 4 open
```

Explanation:
Deletes the line **only if the given word exists in that line**.

Screenshot:
![deleteLineWithWord](screenshots/deleteLineWithWord.png)

---

### 9. Delete All Lines Containing a Word

Command:
```bash
./otTextEditor deleteLineWithWord notes.txt Windows
```

Explanation:
Deletes **all lines containing the specified word**.

Screenshot:
![deleteLineWithWordAll](screenshots/deleteLineWithWordAll.png)

---

### 10. Delete a Word Everywhere in the File

Command:
```bash
./otTextEditor deleteWord notes.txt temp
```

Explanation:
Removes the specified word from the entire file.

Screenshot:
![deleteWord](screenshots/deleteWord.png)

---

### 11. Delete All Empty Lines

Command:
```bash
./otTextEditor deleteEmptyLines notes.txt
```

Explanation:
Removes all blank or empty lines from the file.

Screenshot:
![deleteEmptyLines](screenshots/deleteEmptyLines.png)




---

## Additional Features Implemented
- Update first word only
- Conditional line deletion
- Delete empty lines
- Insert word between two words
- Clean usage instructions

---

## Assignment Constraints Followed
- ✔ Shell scripting only
- ✔ No interactive editors used
- ✔ Command-based text manipulation

---

## Conclusion
This assignment demonstrates how a **custom command-line text editor utility** can be built using shell scripting to perform complex text manipulations efficiently.

End of Assignment – otTextEditor Utility
