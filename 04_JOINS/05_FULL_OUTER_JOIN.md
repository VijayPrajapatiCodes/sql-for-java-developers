# 📚 Lecture 5 - FULL OUTER JOIN

---

# 🎯 What is FULL OUTER JOIN?

FULL OUTER JOIN returns

✔ All rows from Left Table

+

✔ All rows from Right Table

+

✔ Matching Rows

+

✔ Unmatched Rows

If no match exists

↓

Missing values become NULL.

---

# 🤔 Why Do We Need FULL OUTER JOIN?

Employee Table

+----+--------+---------------+
| id | name   | department_id |
+----+--------+---------------+
| 1  | Vijay  | 101           |
| 2  | Rahul  | 102           |
| 3  | Aman   | 105           |
+----+--------+---------------+

Department Table

+---------------+----------------+
| department_id | department_name|
+---------------+----------------+
|101            | IT             |
|102            | HR             |
|103            | Finance        |
+---------------+----------------+

Notice

Employee

Aman

↓

Department 105

doesn't exist.

Finance

↓

No employee.

FULL OUTER JOIN returns BOTH.

---

# Result

+--------+------------+
| Name   | Department |
+--------+------------+
| Vijay  | IT         |
| Rahul  | HR         |
| Aman   | NULL       |
| NULL   | Finance    |
+--------+------------+

---

# Syntax (SQL Server / PostgreSQL)

```sql
SELECT *
FROM employee
FULL OUTER JOIN department
ON employee.department_id =
department.department_id;
```

---

# 🚨 MySQL Reality

MySQL

❌ Does NOT support

FULL OUTER JOIN

If you write

```sql
FULL OUTER JOIN
```

MySQL throws a syntax error.

---

# How to Achieve FULL OUTER JOIN in MySQL?

Use

LEFT JOIN

+

RIGHT JOIN

+

UNION

```sql
SELECT
e.name,
d.department_name
FROM employee e
LEFT JOIN department d
ON e.department_id=d.department_id

UNION

SELECT
e.name,
d.department_name
FROM employee e
RIGHT JOIN department d
ON e.department_id=d.department_id;
```

This gives the same result as FULL OUTER JOIN.

---

# Internal Working

LEFT JOIN

↓

Returns

All Employees

+

Matching Departments

----------------------------

RIGHT JOIN

↓

Returns

All Departments

+

Matching Employees

----------------------------

UNION

↓

Removes Duplicate Rows

↓

Final FULL OUTER JOIN Result

---

# Visualization

LEFT JOIN

Vijay → IT

Rahul → HR

Aman → NULL

--------------------------

RIGHT JOIN

Vijay → IT

Rahul → HR

NULL → Finance

--------------------------

UNION

↓

Vijay → IT

Rahul → HR

Aman → NULL

NULL → Finance

---

# UNION vs UNION ALL

UNION

✔ Removes duplicate rows.

UNION ALL

✔ Keeps duplicate rows.

For FULL OUTER JOIN,

UNION is generally preferred.

---

# Real World Examples

Amazon

Orders

↓

Products

Show

All Orders

+

All Products

Even discontinued products.

--------------------------

Hospital

Doctors

↓

Appointments

Show

Doctors with no appointments

+

Appointments with missing doctors.

--------------------------

College

Students

↓

Courses

Show

Students without courses

+

Courses without students.

--------------------------

HR System

Employees

↓

Departments

Show

Employees without department

+

Departments without employees.

---

# Spring Boot Connection

Native Query

```java
@Query(value="""

SELECT e.name,
d.department_name

FROM employee e

LEFT JOIN department d
ON e.department_id=d.department_id

UNION

SELECT e.name,
d.department_name

FROM employee e

RIGHT JOIN department d
ON e.department_id=d.department_id

""",
nativeQuery=true)
List<Object[]> report();
```

---

# Performance Notes

FULL OUTER JOIN

↓

Usually slower than INNER JOIN.

Reason

Database scans both tables.

Use only when business logic really requires all rows from both sides.

---

# Best Practices

✔ Prefer INNER JOIN when only matching data is needed.

✔ Use LEFT JOIN for most reporting.

✔ Use FULL OUTER JOIN only when unmatched rows from both tables are required.

✔ In MySQL use LEFT JOIN + RIGHT JOIN + UNION.

---

# Common Mistakes

❌ Writing

```sql
FULL OUTER JOIN
```

in MySQL.

It will fail.

----------------------------

❌ Using UNION ALL

instead of UNION

when duplicate rows should be removed.

----------------------------

❌ Assuming FULL OUTER JOIN exists in MySQL.

It doesn't.

---

# Interview Questions

Q1. What is FULL OUTER JOIN?

Q2. Does MySQL support FULL OUTER JOIN?

Q3. How do you implement FULL OUTER JOIN in MySQL?

Q4. Difference between UNION and UNION ALL?

Q5. When should FULL OUTER JOIN be used?

Q6. Why is FULL OUTER JOIN slower?

Q7. Which databases support FULL OUTER JOIN directly?

(PostgreSQL, SQL Server, Oracle)

---

# Summary

FULL OUTER JOIN

↓

All Left Rows

+

All Right Rows

↓

Missing Matches

↓

NULL

↓

MySQL

↓

LEFT JOIN

+

RIGHT JOIN

+

UNION