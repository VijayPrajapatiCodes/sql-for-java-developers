# 📚 Lecture 8 - Multi Table JOIN

---

# 🎯 What is Multi Table JOIN?

A Multi Table JOIN means joining more than two tables in a single SQL query.

Example

Employee

↓

Department

↓

Salary

↓

Project

↓

Attendance

↓

Final Report

---

# Why Do We Need Multi Table JOIN?

Imagine an Employee Management System.

Employee

Stores employee details.

Department

Stores department names.

Salary

Stores salaries.

Project

Stores assigned projects.

Instead of storing everything in one table,

database stores them separately.

JOIN reconnects them whenever needed.

---

# Example Database

Employee

+----+--------+---------+------------+
|id  |name    |dept_id  |project_id  |
+----+--------+---------+------------+
|1   |Vijay   |101      |501         |
|2   |Rahul   |102      |502         |
|3   |Aman    |101      |503         |
+----+--------+---------+------------+

Department

+---------+--------------+
|dept_id  |department     |
+---------+--------------+
|101      |IT            |
|102      |HR            |
+---------+--------------+

Project

+------------+---------------+
|project_id  |project_name   |
+------------+---------------+
|501         |E-Commerce     |
|502         |Payroll        |
|503         |ERP System     |
+------------+---------------+

Salary

+----+---------+
|id  |salary   |
+----+---------+
|1   |70000    |
|2   |55000    |
|3   |65000    |
+----+---------+

---

# Required Output

+--------+-----------+-------------+--------+
|Name    |Department |Project      |Salary  |
+--------+-----------+-------------+--------+
|Vijay   |IT         |E-Commerce   |70000   |
|Rahul   |HR         |Payroll      |55000   |
|Aman    |IT         |ERP System   |65000   |
+--------+-----------+-------------+--------+

---

# Syntax

SELECT
columns
FROM table1
JOIN table2
ON condition
JOIN table3
ON condition
JOIN table4
ON condition;

---

# SQL Example 1

Employee + Department + Salary

```sql
SELECT
e.name,
d.department_name,
s.salary
FROM employee e
INNER JOIN department d
ON e.department_id = d.department_id
INNER JOIN salary s
ON e.id = s.employee_id;
```

---

# SQL Example 2

Employee + Department + Project

```sql
SELECT
e.name,
d.department_name,
p.project_name
FROM employee e
JOIN department d
ON e.department_id = d.department_id
JOIN project p
ON e.project_id = p.project_id;
```

---

# SQL Example 3

Employee + Department + Project + Salary

```sql
SELECT
e.name,
d.department_name,
p.project_name,
s.salary
FROM employee e
JOIN department d
ON e.department_id = d.department_id
JOIN project p
ON e.project_id = p.project_id
JOIN salary s
ON e.id = s.employee_id;
```

---

# Internal Working

Employee

↓

Department

↓

Project

↓

Salary

↓

One Combined Row

Database performs joins one by one.

Employee

↓

JOIN Department

↓

Temporary Result

↓

JOIN Project

↓

Temporary Result

↓

JOIN Salary

↓

Final Result

---

# Real World Example 1

Amazon Order Details

Orders

↓

Customers

↓

Products

↓

Payments

↓

Delivery Address

↓

Final Invoice

Query

```sql
SELECT
o.order_id,
c.customer_name,
p.product_name,
pay.payment_status,
a.city
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products p
ON o.product_id = p.product_id
JOIN payments pay
ON o.payment_id = pay.payment_id
JOIN addresses a
ON o.address_id = a.address_id;
```

---

# Real World Example 2

Hospital

Patient

↓

Doctor

↓

Department

↓

Room

↓

Billing

Complete Patient Report

---

# Real World Example 3

College ERP

Student

↓

Course

↓

Faculty

↓

Department

↓

Attendance

↓

Result

---

# Spring Boot Connection

Entities

Employee

↓

@ManyToOne

Department

↓

@ManyToOne

Project

↓

@OneToOne

Salary

JPQL

```java
@Query("""
SELECT
e.name,
d.departmentName,
p.projectName,
s.salary
FROM Employee e
JOIN e.department d
JOIN e.project p
JOIN e.salary s
""")
List<Object[]> report();
```

Hibernate automatically generates multiple JOINs.

---

# Performance Tips

✔ Join only required tables.

✔ Select only required columns.

✔ Create indexes on foreign keys.

✔ Filter early using WHERE.

✔ Avoid SELECT *.

Example

Wrong

```sql
SELECT *
FROM employee
JOIN department
JOIN project;
```

Correct

```sql
SELECT
e.name,
d.department_name,
p.project_name
FROM employee e
JOIN department d
ON e.department_id = d.department_id
JOIN project p
ON e.project_id = p.project_id;
```

---

# Common Mistakes

❌ Forgetting ON clause.

❌ Joining wrong columns.

❌ Using SELECT *.

❌ Joining unnecessary tables.

❌ No indexes on foreign keys.

---

# Interview Questions

Q1. What is Multi Table JOIN?

Q2. Can SQL join more than two tables?

Q3. How many JOINs can be used in one query?

Answer

There is no fixed SQL limit.

The practical limit depends on the database engine, query complexity, available memory, and performance.

Q4. Which JOIN is mostly used in Multi Table JOIN?

INNER JOIN.

Q5. Why should foreign keys be indexed?

To speed up JOIN operations.

Q6. Why should SELECT * be avoided?

Because it transfers unnecessary data and reduces performance.

Q7. Explain how SQL executes multiple JOINs.

Answer

The database joins tables step by step, producing intermediate results until the final result is generated.

---

# 📌 Summary

Employee

↓

Department

↓

Project

↓

Salary

↓

Attendance

↓

One Final Report

Multi Table JOIN

↓

Industry SQL

↓

Most Frequently Used in Spring Boot Applications