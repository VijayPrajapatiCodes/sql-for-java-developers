# 📚 Lecture 6 - CROSS JOIN

---

# 🎯 What is CROSS JOIN?

CROSS JOIN returns

Every row from Left Table

×

Every row from Right Table

This is called

Cartesian Product.

---

# 🤔 Why is it called Cartesian Product?

Suppose

Employee Table

+----+--------+
| ID | Name   |
+----+--------+
|1   |Vijay   |
|2   |Rahul   |
|3   |Aman    |
+----+--------+

Total Employees

3

Department Table

+----+-------------+
|ID  |Department   |
+----+-------------+
|101 |IT           |
|102 |HR           |
+----+-------------+

Total Departments

2

Result

3 × 2

=

6 Rows

Every employee is paired with every department.

---

# Result

+--------+------------+
| Name   | Department |
+--------+------------+
| Vijay  | IT         |
| Vijay  | HR         |
| Rahul  | IT         |
| Rahul  | HR         |
| Aman   | IT         |
| Aman   | HR         |
+--------+------------+

---

# Syntax

```sql
SELECT columns
FROM employee
CROSS JOIN department;
```

There is NO ON clause.

---

# Internal Working

Employee

↓

Take Vijay

↓

Combine with

IT

↓

Combine with

HR

---------------------

Next

Rahul

↓

Combine with

IT

↓

Combine with

HR

---------------------

Next

Aman

↓

Combine with

IT

↓

Combine with

HR

---

# Formula

Rows Returned

=

Rows in Left Table

×

Rows in Right Table

Examples

10 × 5

=

50 Rows

-------------------

100 × 50

=

5000 Rows

-------------------

1000 × 1000

=

10,00,000 Rows

---

# SQL Example 1

```sql
SELECT
e.name,
d.department_name
FROM employee e
CROSS JOIN department d;
```

---

# SQL Example 2

Product Variants

Color

Red

Blue

Black

Size

S

M

L

XL

CROSS JOIN

↓

Every Color

×

Every Size

Result

12 Product Variants

---

# SQL Example 3

Meal Planner

Breakfast

Lunch

Dinner

×

Monday

Tuesday

Wednesday

Result

Every meal for every day.

---

# 🌍 Real World Examples

E-Commerce

Colors

×

Sizes

↓

Product Variants

--------------------------

Cinema

Movies

×

Screens

↓

Scheduling

--------------------------

School

Teachers

×

Time Slots

↓

Timetable Planning

--------------------------

Hospital

Doctors

×

Shifts

↓

Duty Schedule

--------------------------

Game Development

Weapons

×

Characters

↓

Possible Combinations

---

# Visualization

Employee

Vijay

Rahul

Aman

        ×

Department

IT

HR

↓

Output

Vijay - IT

Vijay - HR

Rahul - IT

Rahul - HR

Aman - IT

Aman - HR

---

# ☕ Spring Boot Connection

Imagine

Color Table

Size Table

Generate Product Variants

```java
Color

×

Size

↓

Variant
```

Backend

↓

Insert all combinations into ProductVariant table.

Many inventory systems do exactly this.

---

# Performance Warning

Suppose

Customers

100000

Orders

50000

CROSS JOIN

↓

100000 × 50000

=

5,000,000,000 Rows

😱

Database may become extremely slow.

---

# Best Practices

✔ Use only when every combination is needed.

✔ Be careful with large tables.

✔ Estimate row count before running.

✔ Prefer INNER JOIN if relationships exist.

---

# Common Mistakes

❌ Forgetting ON clause accidentally.

Example

```sql
SELECT *
FROM employee,
department;
```

This also creates a Cartesian Product.

Many beginners accidentally write this.

-------------------------

❌ Using CROSS JOIN on huge tables.

Can create millions or billions of rows.

-------------------------

❌ Thinking CROSS JOIN finds matching rows.

It doesn't.

It combines everything.

---

# Interview Questions

Q1. What is CROSS JOIN?

Q2. What is Cartesian Product?

Q3. Does CROSS JOIN require an ON clause?

Q4. How many rows are returned?

Q5. Formula for CROSS JOIN?

Q6. Why can CROSS JOIN be dangerous?

Q7. Give real-world examples of CROSS JOIN.

---

# 📌 Summary

CROSS JOIN

↓

Every Left Row

×

Every Right Row

↓

Cartesian Product

↓

Rows

=

m × n

↓

No ON Clause