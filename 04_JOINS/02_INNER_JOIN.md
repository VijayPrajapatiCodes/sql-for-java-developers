# 📚 Lecture 2 - INNER JOIN

---

# 🎯 What is INNER JOIN?

INNER JOIN returns only the rows that have matching values in both tables.

Simple Definition

Employee Table

+

Department Table

↓

Only Matching Records

---

# 🤔 Why Do We Need INNER JOIN?

Employee Table

+----+--------+---------------+
| id | name   | department_id |
+----+--------+---------------+
| 1  | Vijay  | 101           |
| 2  | Rahul  | 102           |
| 3  | Aman   | 101           |
| 4  | Neha   | 105           |
+----+--------+---------------+

Department Table

+---------------+----------------+
| department_id | department_name|
+---------------+----------------+
| 101           | IT             |
| 102           | HR             |
| 103           | Finance        |
+---------------+----------------+

Notice

Department 105

doesn't exist.

INNER JOIN ignores it.

---

# Result

+--------+------------+
| Name   | Department |
+--------+------------+
| Vijay  | IT         |
| Rahul  | HR         |
| Aman   | IT         |
+--------+------------+

Neha is not returned because

105 has no matching department.

---

# Syntax

```sql
SELECT columns
FROM table1
INNER JOIN table2
ON table1.column = table2.column;
```

INNER keyword is optional.

These are exactly the same.

```sql
SELECT *
FROM employee
JOIN department
ON employee.department_id =
department.department_id;
```

```sql
SELECT *
FROM employee
INNER JOIN department
ON employee.department_id =
department.department_id;
```

---

# Step-by-Step Internal Working

Employee Table

↓

Read First Employee

↓

department_id = 101

↓

Search Department Table

↓

101 Found

↓

Merge Both Rows

↓

Return Result

-------------------------

Next Employee

↓

department_id = 102

↓

Found

↓

Return

-------------------------

Next Employee

↓

department_id =105

↓

Not Found

↓

Ignored

---

# Visualization

Employee

101

↓

Department

101

↓

Matched

↓

Output

----------------

Employee

105

↓

Department

Not Found

↓

Ignored

---

# SQL Example 1

Display Employee Name and Department.

```sql
SELECT
e.name,
d.department_name
FROM employee e
INNER JOIN department d
ON e.department_id=d.department_id;
```

Output

| Name | Department |
|------|------------|
| Vijay | IT |
| Rahul | HR |
| Aman | IT |

---

# SQL Example 2

Employee Salary Table

Salary

+----+--------+
| id | salary |
+----+--------+
| 1  | 40000  |
| 2  | 35000  |
| 3  | 50000  |
+----+--------+

Query

```sql
SELECT
e.name,
s.salary
FROM employee e
INNER JOIN salary s
ON e.id=s.id;
```

---

# SQL Example 3

Students and Courses

Student

+----+-------+-----------+
|id  |name   |course_id  |
+----+-------+-----------+
|1   |Aman   |1          |
|2   |Riya   |2          |
+----+-------+-----------+

Course

+-----------+-------------+
|course_id  |course_name  |
+-----------+-------------+
|1          |Java         |
|2          |Python       |
+-----------+-------------+

```sql
SELECT
s.name,
c.course_name
FROM student s
INNER JOIN course c
ON s.course_id=c.course_id;
```

---

# 🧠 Venn Diagram Concept

```
Employee          Department

      _________
     /         \
    /   Match   \
    \           /
     \_________/

Only the common (intersection) area is returned.
```

---

# 🌍 Real World Examples

Amazon

Orders

↓

Customers

↓

Only valid orders having customers.

----------------------------

Hospital

Patients

↓

Doctors

↓

Only assigned doctors.

----------------------------

School

Students

↓

Courses

↓

Only enrolled students.

----------------------------

Bank

Accounts

↓

Customers

↓

Only linked accounts.

---

# ☕ Spring Boot Connection

Employee Entity

```java
@ManyToOne
@JoinColumn(name="department_id")
private Department department;
```

JPQL

```java
@Query("""
SELECT e.name,
d.departmentName
FROM Employee e
JOIN e.department d
""")
List<Object[]> employeeReport();
```

Generated SQL

```sql
SELECT
e.name,
d.department_name
FROM employee e
INNER JOIN department d
ON e.department_id=d.department_id;
```

---

# Performance Tip ⭐⭐⭐⭐⭐

Wrong

```sql
SELECT *
FROM employee e
INNER JOIN department d
ON e.department_id=d.department_id;
```

Correct

```sql
SELECT
e.name,
d.department_name
FROM employee e
INNER JOIN department d
ON e.department_id=d.department_id;
```

Always fetch only required columns.

---

# 💡 Best Practices

✔ Use aliases (e, d).

✔ Index join columns.

✔ Join only required tables.

✔ Select required columns.

✔ Keep ON condition meaningful.

---

# ⚠ Common Mistakes

❌ Joining wrong columns.

Wrong

```sql
ON employee.id=department.department_id
```

Correct

```sql
ON employee.department_id=
department.department_id
```

--------------------------

❌ Forgetting ON clause.

```sql
JOIN department
```

Creates Cartesian Product.

--------------------------

❌ Using SELECT *

Avoid in production.

---

# 🎯 Interview Questions

Q1. What is INNER JOIN?

Q2. Difference between JOIN and INNER JOIN?

Q3. Which rows are returned by INNER JOIN?

Q4. What happens to unmatched rows?

Q5. Why is the ON clause required?

Q6. Can INNER JOIN be used on multiple tables?

Q7. Which JOIN is most commonly used?

---

# 📌 Summary

INNER JOIN

↓

Reads Left Table

↓

Finds Matching Row

↓

Combines Data

↓

Returns Only Matching Rows

Unmatched Rows

↓

Ignored