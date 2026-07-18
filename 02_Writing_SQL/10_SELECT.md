# 📚 Lecture 10 - SELECT Statement

---

# 🎯 What is SELECT?

SELECT is a DQL (Data Query Language) command.

It is used to retrieve (fetch/read) data from one or more tables.

SELECT never inserts, updates or deletes data.

It only reads data.

---

# 🤔 Why Do We Need SELECT?

Suppose the Student table contains:

+----+--------+-----+
| id | name   | age |
+----+--------+-----+
| 1  | Vijay  | 21  |
| 2  | Rahul  | 22  |
| 3  | Aman   | 20  |
+----+--------+-----+

Now you want to see the students.

You use

SELECT

---

# 📖 Basic Syntax

```sql
SELECT column_name
FROM table_name;
```

Example

```sql
SELECT name
FROM student;
```

---

# SELECT *

To fetch every column

```sql
SELECT *
FROM student;
```

Output

+----+--------+-----+
| id | name   | age |
+----+--------+-----+
| 1  | Vijay  | 21  |
| 2  | Rahul  | 22  |
| 3  | Aman   | 20  |
+----+--------+-----+

The asterisk (*) means

"All Columns"

---

# Select Specific Columns

```sql
SELECT name, age
FROM student;
```

Output

+--------+-----+
| name   | age |
+--------+-----+
| Vijay  | 21  |
| Rahul  | 22  |
| Aman   | 20  |
+--------+-----+

Only requested columns are returned.

---

# Column Alias (AS)

Alias means a temporary name.

```sql
SELECT
name AS Student_Name,
age AS Student_Age
FROM student;
```

Output

+---------------+-------------+
| Student_Name  | Student_Age |
+---------------+-------------+

Alias does not change the actual column name.

It changes only the output.

---

# DISTINCT

DISTINCT removes duplicate values.

Example

Department Table

+-------------+
| department  |
+-------------+
| IT          |
| HR          |
| IT          |
| Sales       |
+-------------+

Query

```sql
SELECT DISTINCT department
FROM employee;
```

Output

IT

HR

Sales

Duplicate IT is removed.

---

# Calculated Columns

SELECT can perform calculations.

```sql
SELECT
salary,
salary + 5000 AS New_Salary
FROM employee;
```

Output

+--------+------------+
| salary | New_Salary |
+--------+------------+
| 30000  | 35000      |
| 40000  | 45000      |
+--------+------------+

---

# 🏗 Internal Working

Application

↓

SELECT Query

↓

MySQL Optimizer

↓

Table Scan / Index Scan

↓

Matching Records

↓

Result Returned

---

# ☕ Spring Boot Connection

Java

```java
List<Student> students =
studentRepository.findAll();
```

Hibernate internally executes

```sql
SELECT *
FROM student;
```

Custom Repository

```java
findByName("Vijay")
```

Internally

```sql
SELECT *
FROM student
WHERE name='Vijay';
```

---

# 💡 Best Practices

✔ Never use SELECT * in production unless required.

✔ Select only needed columns.

✔ Use aliases for readable reports.

✔ Use DISTINCT only when necessary.

---

# ⚠ Common Mistakes

❌

```sql
SELECT FROM student;
```

Missing column names.

-----------------------

❌

```sql
SELECT name age
FROM student;
```

Missing comma.

Correct

```sql
SELECT name, age
FROM student;
```

-----------------------

❌ Using SELECT * everywhere.

It transfers unnecessary data.

---

# 🎯 Interview Questions

Q1. What is SELECT?

Q2. Difference between SELECT * and selecting specific columns?

Q3. What is DISTINCT?

Q4. What is an Alias?

Q5. Why should SELECT * be avoided in production?

---

# 📌 Summary

- SELECT retrieves data.
- It belongs to DQL.
- SELECT * fetches all columns.
- Specific columns improve performance.
- DISTINCT removes duplicates.
  - AS creates temporary column names.