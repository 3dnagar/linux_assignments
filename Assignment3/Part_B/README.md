## Part B – Tom / Cat / Tomcat Script

## Objective
Create a shell script (`printTomcat.sh`) that prints output based on number divisibility rules:

- `tom` → divisible by 3  
- `cat` → divisible by 5  
- `tomcat` → divisible by 15  

---

## Script Name
printTomcat.sh

Make the script executable:
```bash
chmod +x printTomcat.sh
```

---

## Usage
```bash
./printTomcat.sh <number>
```

---

##  Number Not Divisible by 3 or 5

Command:
```bash
./printTomcat.sh 7
```

Output:
```
Not a multiple of 3, 5 or 15
```

Screenshot:
![7](screenshots/print-7.png)

---

##  Number Divisible by 3

Command:
```bash
./printTomcat.sh 6
```

Output:
```
tom
```

Screenshot:
![6](screenshots/print-6.png)

---

##  Number Divisible by 5

Command:
```bash
./printTomcat.sh 10
```

Output:
```
cat
```

Screenshot:
![10](screenshots/print-10.png)

---

##  Number Divisible by 15

Command:
```bash
./printTomcat.sh 30
```

Output:
```
tomcat
```

Screenshot:
![30](screenshots/print-30.png)

---

## Assignment Constraints Followed
- ✔ Bash scripting only
- ✔ Input validation implemented
- ✔ Conditional logic used
- ✔ No external utilities
- ✔ Terminal-based execution

---

## Conclusion
This assignment demonstrates:
- Conditional logic and arithmetic operations in shell scripting (Part B)

End of Assignment
