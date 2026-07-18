# 📚 Lecture 4 - RIGHT JOIN

---

# 🎯 What is RIGHT JOIN?

RIGHT JOIN returns:

✔ All rows from the Right Table

+

✔ Matching rows from the Left Table

If no matching row exists,

Left table columns become NULL.

---

# 🤔 Why Do We Need RIGHT JOIN?

Employee Table

+----+--------+---------------+
| id | name   | department_id |
+----+--------+---------------+
| 1  | Vijay  | 101           |
| 2  | Rahul  | 102           |
| 3  | Aman   | 101           |
+----+--------+---------------+

Department Table

+---------------+----------------+
| department_id | department_name|
+---------------+----------------+
| 101           | IT             |
| 102           | HR             |
| 103           | Finance        |
| 104           | Marketing      |
+---------------+----------------+

Notice

Finance

Marketing

have no employees.

RIGHT JOIN keeps them.

---

# Result

+------------+--------+
| Department | Name   |
+------------+--------+
| IT         | Vijay  |
| IT         | Aman   |
| HR         | Rahul  |
| Finance    | NULL   |
| Marketing  | NULL   |
+------------+--------+

---

# Syntax

```sql
SELECT columns
FROM employee e
RIGHT JOIN department d
ON e.department_id = d.department_id;
```

---

# Internal Working

Department Table

↓

Read First Department

↓

Find Matching Employee

↓

Found?

↓

Yes

↓

Return Combined Row

-------------------------

Department

↓

Marketing

↓

Employee Found?

↓

No

↓

Still Return Department

↓

Employee Columns = NULL

---

# Visualization

Department

101

↓

Employee

101

↓

Match

↓

Output

--------------------------

Department

104

↓

Employee

Not Found

↓

Department Returned

Employee = NULL

---

# SQL Example 1

Display departments with employees.

```sql
SELECT
d.department_name,
e.name
FROM employee e
RIGHT JOIN department d
ON e.department_id=d.department_id;
```

---

# SQL Example 2

Find departments having no employees.

```sql
SELECT
d.department_name
FROM employee e
RIGHT JOIN department d
ON e.department_id=d.department_id
WHERE e.id IS NULL;
```

Output

Finance

Marketing

This is a very common interview question.

---

# SQL Example 3

Department + Manager

Department

+----+-------------+------------+
| id | department  | manager_id |
+----+-------------+------------+
|101 | IT          |1           |
|102 | HR          |2           |
|103 | Finance     |NULL        |
+----+-------------+------------+

Manager

+----+--------+
| id | name   |
+----+--------+
|1   |Amit    |
|2   |Neha    |
+----+--------+

```sql
SELECT
d.department,
m.name
FROM manager m
RIGHT JOIN department d
ON m.id=d.manager_id;
```

Finance

↓

NULL

because no manager exists.

---

# LEFT JOIN vs RIGHT JOIN

LEFT JOIN

✔ All Left Rows

RIGHT JOIN

✔ All Right Rows

Think like this

LEFT JOIN

Left table is important.

RIGHT JOIN

Right table is important.

---

# 🧠 Venn Diagram

```
        _____________
   ____/#############|
  (     #############|
   ----\#############|
        -------------'
```

The shaded area represents **all rows from the right table**, including matched and unmatched rows.

---

# 🌍 Real World Examples

HR Portal

Departments

↓

Employees

RIGHT JOIN

Show every department,

even if no employee exists.

--------------------------

College

Courses

↓

Students

RIGHT JOIN

Show every course,

even if nobody enrolled.

--------------------------

Hospital

Doctors

↓

Appointments

RIGHT JOIN

Show every doctor,

even if no appointment exists.

--------------------------

Bank

Loan Types

↓

Customers

RIGHT JOIN

Show all loan schemes,

even if nobody has applied.

---

# ☕ Spring Boot Connection

Most developers rarely write RIGHT JOIN directly.

Instead,

they reverse the table order and use LEFT JOIN.

Example

Instead of

```sql
employee
RIGHT JOIN
department
```

Developers usually write

```sql
department
LEFT JOIN
employee
```

Both produce similar results when the table order is swapped.

---

# 💡 Best Practices

✔ Prefer LEFT JOIN if possible.

✔ Use RIGHT JOIN only when the right table is the primary table.

✔ Index join columns.

✔ Fetch only required columns.

---

# ⚠ Common Mistakes

❌ Confusing LEFT JOIN with RIGHT JOIN.

Remember

LEFT JOIN

↓

Left table always survives.

RIGHT JOIN

↓

Right table always survives.

----------------------------

❌ Using

```sql
WHERE employee.id IS NOT NULL
```

This removes departments without employees and makes the query behave like an INNER JOIN.

----------------------------

❌ Forgetting ON clause.

Creates Cartesian Product.

---

# 🎯 Interview Questions

Q1. What is RIGHT JOIN?

Q2. Difference between LEFT JOIN and RIGHT JOIN?

Q3. Which table's rows are always returned?

Q4. What happens when no matching row exists?

Q5. How do you find departments without employees?

Q6. Is RIGHT JOIN commonly used in industry?

Q7. How can RIGHT JOIN be replaced with LEFT JOIN?

---

# 📌 Summary

RIGHT JOIN

↓

All Right Rows

↓

Matching Left Rows

↓

No Match?

↓

NULL

↓

Final Result