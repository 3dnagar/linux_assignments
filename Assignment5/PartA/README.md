# Linux Assignment – Part A (Template Engine)

## Objective
In this assignment, a shell script (`templateEngine.sh`) is created to act as a **simple template engine**.

The script:
- Takes a template file as input
- Replaces variables written in `{{variable}}` format
- Accepts key=value pairs as arguments
- Generates the final output by replacing placeholders with actual values

---

## Script Name
templateEngine.sh

Make the script executable:
```bash
chmod +x templateEngine.sh
```

---

## Template File Format

Variables in the template file must be written using **double curly braces**.

Example template file (`trainer.template`):
```
{{fname}} is trainer of {{topic}}
```


---

## Usage

```bash
./templateEngine.sh <template_file> key1=value1 key2=value2 ...
```

Example:
```bash
./templateEngine.sh trainer.template fname=sandeep topic=linux
```

---

## 1. Run Template Engine With Arguments

Command:
```bash
./templateEngine.sh trainer.template fname=sandeep topic=linux
```

Explanation:
- `fname` replaces `{{fname}}`
- `topic` replaces `{{topic}}`
- The template file is updated with actual values

Screenshot:
![run-template-engine](screenshots/run-template-engine.png)

---

## 2. Output After Replacement

Updated File Content:
```
sandeep is trainer of linux
```

Explanation:
All placeholders in the template are replaced using the provided key=value pairs.

Screenshot:
![output](screenshots/output.png)

---


## Assignment Constraints Followed
- ✔ Bash scripting only
- ✔ No external tools like `sed` or `awk`
- ✔ Template updated via script
- ✔ Terminal-based execution

---

## Conclusion
This assignment demonstrates how a basic **template engine** can be implemented using shell scripting and string manipulation techniques.

End of Assignment – Template Engine
