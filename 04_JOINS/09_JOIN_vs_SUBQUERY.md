# 📚 Lecture 9 - JOIN vs SUBQUERY

---

# 🎯 What is JOIN?

JOIN combines data from two or more tables.

Example

Employee

↓

Department

↓

One Result

```sql
SELECT
e.name,
d.department_name
FROM employee e
JOIN department d
ON e.department_id=d.department_id;
```

---

# 🎯 What is a SUBQUERY?

A SUBQUERY is a query inside another query.

Example

```sql
SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);
```

Inner Query

↓

Returns Average Salary

↓

Outer Query

↓

Returns employees earning above average.

---

# Visualization

JOIN

```
Employee

      +

Department

      ↓

Combined Result
```

---------------------------

SUBQUERY

```
Inner Query

↓

Result

↓

Outer Query

↓

Final Result
```

---

# Types of Subqueries

1.

Single Row Subquery

Returns one row.

Example

```sql
SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);
```

---

2.

Multiple Row Subquery

Returns multiple rows.

Example

```sql
SELECT *
FROM employee
WHERE department_id IN
(
SELECT department_id
FROM department
WHERE location='Delhi'
);
```

---

3.

Correlated Subquery

Runs once for every row.

Example

```sql
SELECT e.name
FROM employee e
WHERE salary >
(
SELECT AVG(salary)
FROM employee
WHERE department_id=e.department_id
);
```

---

# JOIN vs SUBQUERY

| Feature | JOIN | SUBQUERY |
|---------|------|----------|
| Combines tables | ✅ | ❌ |
| Query inside query | ❌ | ✅ |
| Better for reports | ✅ | ❌ |
| Better for filtering | Sometimes | ✅ |
| Easy to read | Usually | Depends |
| Performance | Usually Faster | Can be slower |

---

# When to Use JOIN?

✔ Reports

✔ Dashboards

✔ Employee Details

✔ Order Details

✔ Product Reports

✔ Customer Reports

Example

Employee

↓

Department

↓

Salary

↓

Project

↓

One Report

---

# When to Use SUBQUERY?

✔ Average Salary

✔ Maximum Salary

✔ Top Performer

✔ Highest Order

✔ Nested Filtering

Example

Employees

earning

more than average salary.

---

# SQL Example 1

JOIN

```sql
SELECT
e.name,
d.department_name
FROM employee e
JOIN department d
ON e.department_id=d.department_id;
```

---

# SQL Example 2

SUBQUERY

```sql
SELECT *
FROM employee
WHERE salary=
(
SELECT MAX(salary)
FROM employee
);
```

---

# SQL Example 3

JOIN + GROUP BY

```sql
SELECT
d.department_name,
AVG(s.salary)
FROM employee e
JOIN department d
ON e.department_id=d.department_id
JOIN salary s
ON e.id=s.employee_id
GROUP BY d.department_name;
```

---

# SQL Example 4

Correlated Subquery

```sql
SELECT
name
FROM employee e
WHERE salary>
(
SELECT AVG(salary)
FROM employee
WHERE department_id=e.department_id
);
```

---

# Real World Example

Amazon

Orders

↓

Customers

↓

Products

↓

Payments

JOIN

-------------------------

Find customers

whose total orders

>

Average Orders

↓

SUBQUERY

---

# Spring Boot Connection

JOIN

JPQL

```java
@Query("""
SELECT
e.name,
d.departmentName
FROM Employee e
JOIN e.department d
""")
```

----------------------------

Native Query

Subquery

```sql
SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);
```

---

# Performance Comparison

JOIN

✔ Optimized

✔ Faster

✔ Better for Reports

----------------------------

SUBQUERY

✔ Easier for Nested Logic

✔ Sometimes Slower

Especially

Correlated Subqueries

---

# Best Practices

✔ Use JOIN for combining tables.

✔ Use SUBQUERY for filtering based on another query.

✔ Avoid unnecessary nested queries.

✔ Prefer JOIN for dashboards and reports.

✔ Create indexes for better performance.

---

# Common Mistakes

❌ Using SUBQUERY when JOIN is simpler.

❌ Writing deeply nested subqueries.

❌ Using SELECT *.

❌ Forgetting indexes.

---

# Interview Questions

Q1.

Difference between JOIN and SUBQUERY?

---

Q2.

Which is faster?

Answer

Usually JOIN.

---

Q3.

Can JOIN replace SUBQUERY?

Sometimes.

Not always.

---

Q4.

Can SUBQUERY replace JOIN?

Sometimes.

Not always.

---

Q5.

What is Correlated Subquery?

---

Q6.

Which is used more in Spring Boot?

JOIN

---

Q7.

When should SUBQUERY be preferred?

Filtering

Aggregations

Nested Logic

---

# 📌 Summary

JOIN

↓

Combine Tables

↓

Reports

↓

Dashboards

↓

Usually Faster

---------------------------

SUBQUERY

↓

Query Inside Query

↓

Filtering

↓

Nested Logic

↓

Sometimes Slower