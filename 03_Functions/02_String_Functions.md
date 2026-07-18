# 📚 Lecture 2 - String Functions

---

# 🎯 What are String Functions?

String Functions are built-in SQL functions used to manipulate, format, and analyze text data.

They help us:

- Convert text to uppercase/lowercase
- Join multiple strings
- Find string length
- Extract part of a string
- Remove extra spaces
- Replace text

---

# 🤔 Why Do We Need String Functions?

Suppose the Employee table contains:

| id | name         |
|----|--------------|
|1|vijay|
|2|RAHUL|
|3|  Aman  |

Problems:

- Different letter cases
- Extra spaces
- Need formatted output

String Functions solve these problems.

---

# String Functions Covered

✔ UPPER()

✔ LOWER()

✔ LENGTH()

✔ CONCAT()

✔ SUBSTRING()

✔ TRIM()

✔ REPLACE()

---

# 1. UPPER()

Converts text into uppercase.

Syntax

```sql
SELECT UPPER(name)
FROM employee;
```

Output

```
VIJAY

RAHUL

AMAN
```

---

# 2. LOWER()

Converts text into lowercase.

```sql
SELECT LOWER(name)
FROM employee;
```

Output

```
vijay

rahul

aman
```

---

# 3. LENGTH()

Returns the number of characters.

```sql
SELECT LENGTH(name)
FROM employee;
```

Example

```
Vijay

↓

5
```

---

# 4. CONCAT()

Joins two or more strings.

```sql
SELECT CONCAT(first_name,' ',last_name)
AS Full_Name
FROM employee;
```

Output

```
Vijay Prajapati

Rahul Sharma
```

---

# 5. SUBSTRING()

Extracts part of a string.

Syntax

```sql
SELECT SUBSTRING(name,1,3)
FROM employee;
```

Example

```
Vijay

↓

Vij
```

Meaning

Start = 1

Length = 3

---

# 6. TRIM()

Removes extra spaces from both sides.

Before

```
"   Vijay   "
```

After

```
"Vijay"
```

Query

```sql
SELECT TRIM(name)
FROM employee;
```

---

# 7. REPLACE()

Replaces one string with another.

```sql
SELECT REPLACE(name,'V','M')
FROM employee;
```

Example

```
Vijay

↓

Mijay
```

---

# 🌍 Real Life Examples

Login System

↓

LOWER(email)

-------------------------

Report

↓

UPPER(name)

-------------------------

Certificate

↓

CONCAT(first_name,last_name)

-------------------------

Search

↓

TRIM(user_input)

---

# 🏗 Internal Working

Database

↓

Reads Text

↓

Applies Function

↓

Returns Modified Text

---

# ☕ Spring Boot Connection

Java

```java
@Query("""
SELECT UPPER(e.name)
FROM Employee e
""")
List<String> getUpperNames();
```

Generated SQL

```sql
SELECT UPPER(name)
FROM employee;
```

---

# 💡 Best Practices

✔ Store original data.

✔ Apply formatting while reading.

✔ Use CONCAT for Full Name.

✔ Use TRIM before comparisons.

---

# ⚠ Common Mistakes

❌ Assuming UPPER() changes stored data.

It only changes the output.

----------------------------

❌ Forgetting spaces in CONCAT.

Wrong

```
VijayPrajapati
```

Correct

```sql
CONCAT(first_name,' ',last_name)
```

----------------------------

❌ Confusing SUBSTRING() start position.

SQL starts counting from **1**, not 0.

---

# 🎯 Interview Questions

Q1. What is UPPER()?

Q2. Difference between UPPER() and LOWER()?

Q3. What does LENGTH() return?

Q4. What is CONCAT()?

Q5. What does TRIM() do?

Q6. What is REPLACE() used for?

Q7. From which position does SUBSTRING() start?

---

# 📌 Summary

- UPPER() → Converts text to uppercase.
- LOWER() → Converts text to lowercase.
- LENGTH() → Counts characters.
- CONCAT() → Joins strings.
- SUBSTRING() → Extracts part of a string.
- TRIM() → Removes extra spaces.
- REPLACE() → Replaces text.