# Linux Assignment – Part A (Star Pattern Generator)

## Objective
In this assignment, a shell script (`drawStar.sh`) is created to generate **different star patterns** based on:
- Size (number of rows)
- Type (pattern type)

The script accepts **two arguments**:
1. Size
2. Pattern type (t1 to t7)

Note:
- Only shell scripting and basic Linux commands are used
- Script is executed from terminal

---

## Script Name
drawStar.sh

Make the script executable:
```bash
chmod +x drawStar.sh
```

---

## Usage
```bash
./drawStar.sh <size> <type>
```

Example:
```bash
./drawStar.sh 5 t1
```

---

## 1. Pattern Type t1 (Right Aligned Increasing Triangle)

Command:
```bash
./drawStar.sh 5 t1
```

Output:
```
    *
   **
  ***
 ****
*****
```

Explanation:
Prints a right-aligned triangle with increasing stars.

Screenshot:
![t1](screenshots/t1.png)

---

## 2. Pattern Type t2 (Left Aligned Increasing Triangle)

Command:
```bash
./drawStar.sh 5 t2
```

Output:
```
*
**
***
****
*****
```

Explanation:
Prints a left-aligned triangle with increasing stars.

Screenshot:
![t2](screenshots/t2.png)

---

## 3. Pattern Type t3 (Centered Pyramid)

Command:
```bash
./drawStar.sh 5 t3
```

Output:
```
    *
   ***
  *****
 *******
*********
```

Explanation:
Prints a centered pyramid using odd number of stars.

Screenshot:
![t3](screenshots/t3.png)

---

## 4. Pattern Type t4 (Left Aligned Decreasing Triangle)

Command:
```bash
./drawStar.sh 5 t4
```

Output:
```
*****
****
***
**
*
```

Explanation:
Prints a left-aligned triangle with decreasing stars.

Screenshot:
![t4](screenshots/t4.png)

---

## 5. Pattern Type t5 (Right Aligned Decreasing Triangle)

Command:
```bash
./drawStar.sh 5 t5
```

Output:
```
*****
 ****
  ***
   **
    *
```

Explanation:
Prints a right-aligned triangle with decreasing stars.

Screenshot:
![t5](screenshots/t5.png)

---

## 6. Pattern Type t6 (Inverted Centered Pyramid)

Command:
```bash
./drawStar.sh 5 t6
```

Output:
```
*********
 *******
  *****
   ***
    *
```

Explanation:
Prints an inverted centered pyramid.

Screenshot:
![t6](screenshots/t6.png)

---

## 7. Pattern Type t7 (Diamond Pattern)

Command:
```bash
./drawStar.sh 5 t7
```

Output:
```
    *
   ***
  *****
 *******
*********
 *******
  *****
   ***
    *
```

Explanation:
Prints a diamond shape by combining pyramid and inverted pyramid.

Screenshot:
![t7](screenshots/t7.png)

---



---

## Assignment Constraints Followed
- ✔ Uses only Bash scripting
- ✔ Accepts dynamic input (size & type)
- ✔ Functions used for each pattern
- ✔ Input validation implemented
- ✔ Terminal-based execution

---

## Conclusion
This assignment demonstrates effective use of shell scripting concepts such as loops, functions, conditionals, and pattern generation using stars.

End of Assignment – Part A
