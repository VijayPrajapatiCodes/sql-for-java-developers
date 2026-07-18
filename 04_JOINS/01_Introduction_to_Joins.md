# 📚 Lecture 1 - Introduction to SQL JOINS

---

# 🎯 What is a JOIN?

A JOIN is used to combine data from two or more tables based on a related column.

Think of JOIN as a bridge between tables.

Without JOIN

↓

One Table

↓

Limited Information

-------------------------

With JOIN

↓

Multiple Tables

↓

Complete Information

---

# 🤔 Why Do We Need JOINS?

Imagine you're building an E-Commerce application.

You have two tables.

Employee Table

+----+--------+---------------+
| id | name   | department_id |
+----+--------+---------------+
| 1  | Vijay  | 101           |
| 2  | Rahul  | 102           |
| 3  | Aman   | 101           |
| 4  | Neha   | 103           |
+----+--------+---------------+

Department Table

+---------------+----------------+
| department_id | department_name|
+---------------+----------------+
| 101           | IT             |
| 102           | HR             |
| 103           | Finance        |
+---------------+----------------+

Question

Display

Employee Name

Department Name

Problem

Employee table has only

department_id

Department table has

department_name

JOIN combines them.

---

# Result After JOIN

+--------+----------------+
| Name   | Department      |
+--------+----------------+
| Vijay  | IT             |
| Rahul  | HR             |
| Aman   | IT             |
| Neha   | Finance        |
+--------+----------------+

---

# Why Database Design Uses Multiple Tables?

Imagine one huge table.

+------------------------------------------------------------+

Employee

Department

Manager

Salary

Attendance

Projects

Address

+------------------------------------------------------------+

Problems

❌ Duplicate Data

❌ Large Storage

❌ Slow Queries

❌ Difficult Updates

Instead

Database is normalized.

Employee

↓

Department

↓

Salary

↓

Attendance

↓

Projects

Each stored separately.

JOIN reconnects them whenever needed.

---

# What is a Common Column?

A common column is the column that exists in multiple tables and is used to establish relationships.

Example

Employee

department_id

↓

Department

department_id

Common Column

↓

department_id

---

# JOIN Syntax

```sql
SELECT columns
FROM table1
JOIN table2
ON table1.common_column = table2.common_column;
```

Example

```sql
SELECT
e.name,
d.department_name
FROM employee e
JOIN department d
ON e.department_id = d.department_id;
```

---

# How JOIN Works Internally

Employee Table

↓

Read Row

↓

Find Matching department_id

↓

Department Table

↓

Combine Data

↓

Return Result

Visualization

Employee

101

↓

Department

101

↓

Matched

↓

Output Row

---

# Types of JOINS

1️⃣ INNER JOIN

Returns only matching rows.

--------------------------

2️⃣ LEFT JOIN

Returns all rows from Left table.

Matching rows from Right table.

--------------------------

3️⃣ RIGHT JOIN

Returns all rows from Right table.

Matching rows from Left table.

--------------------------

4️⃣ FULL OUTER JOIN

Returns all rows from both tables.

--------------------------

5️⃣ CROSS JOIN

Every row with every row.

--------------------------

6️⃣ SELF JOIN

Join a table with itself.

---

# Real Life Examples

Amazon

Orders

↓

Customers

↓

JOIN

--------------------------

Hospital

Patient

↓

Doctor

↓

JOIN

--------------------------

School

Student

↓

Course

↓

JOIN

--------------------------

Bank

Account

↓

Customer

↓

JOIN

--------------------------

Facebook

Users

↓

Posts

↓

JOIN

---

# ☕ Spring Boot Connection

Entities

Employee

↓

@ManyToOne

↓

Department

Hibernate internally generates JOIN queries.

Example

```java
@Entity
class Employee{

    @ManyToOne
    private Department department;

}
```

Generated SQL

```sql
SELECT *
FROM employee
JOIN department
ON employee.department_id =
department.department_id;
```

---

# 💡 Best Practices

✔ Use meaningful aliases.

Example

```sql
employee e

department d
```

✔ Join only required tables.

✔ Select only required columns.

✔ Ensure join columns are indexed.

---

# ⚠ Common Mistakes

❌ Forgetting ON clause.

Wrong

```sql
SELECT *
FROM employee
JOIN department;
```

This produces a Cartesian Product.

--------------------------

❌ Joining wrong columns.

Wrong

```sql
employee.id = department.id
```

Correct

```sql
employee.department_id =
department.department_id
```

--------------------------

❌ Using SELECT *

Fetch only required columns.

---

# 🎯 Interview Questions

Q1. What is JOIN?

Q2. Why do we use JOIN?

Q3. What is a common column?

Q4. Why are databases split into multiple tables?

Q5. What are different types of JOINS?

Q6. What is the purpose of the ON clause?

Q7. What happens if ON is omitted?

---

# 📌 Summary

JOIN

↓

Connects Multiple Tables

↓

Uses Common Column

↓

Returns Combined Data

Types

✔ INNER JOIN

✔ LEFT JOIN

✔ RIGHT JOIN

✔ FULL OUTER JOIN

✔ CROSS JOIN

✔ SELF JOIN