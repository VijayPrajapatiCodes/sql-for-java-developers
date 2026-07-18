# 📚 Lecture 4 - Correlated SubQuery

---

# 🎯 What is a Correlated SubQuery?

A Correlated SubQuery is a subquery that depends on the outer query.

It cannot execute independently.

It needs values from the outer query.

---

# Normal SubQuery

Runs

↓

One Time

↓

Returns Result

↓

Outer Query Uses It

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

Average salary is calculated once.

---

# Correlated SubQuery

Runs

↓

Every Employee

↓

Runs Again

↓

Again

↓

Again

↓

Again...

---

# Visualization

Employee

↓

Vijay

↓

Run SubQuery

↓

Rahul

↓

Run SubQuery

↓

Neha

↓

Run SubQuery

↓

Aman

↓

Run SubQuery

---

# Example Table

Employee

+----+--------+--------+--------------+
|id  |name    |salary  |department_id |
+----+--------+--------+--------------+
|1   |Vijay   |50000   |101           |
|2   |Rahul   |70000   |101           |
|3   |Neha    |80000   |102           |
|4   |Aman    |60000   |102           |
|5   |Rohit   |75000   |102           |
+----+--------+--------+--------------+

---

# Problem

Find employees whose salary is greater than the average salary of their own department.

Notice

Average salary is different for every department.

Department 101

Average

60000

Department 102

Average

71666

A single average cannot solve this.

Hence

Correlated SubQuery.

---

# SQL Query

```sql
SELECT
e.name,
e.salary,
e.department_id
FROM employee e
WHERE e.salary >
(
SELECT AVG(e2.salary)
FROM employee e2
WHERE e2.department_id = e.department_id
);
```

---

# Internal Working

First Row

Employee

Vijay

Department

101

↓

SubQuery

```sql
SELECT AVG(salary)

FROM employee

WHERE department_id=101;
```

Average

60000

Compare

50000 > 60000

False

-----------------------

Second Row

Rahul

↓

Run Again

Department

101

↓

Average

60000

↓

70000 > 60000

True

-----------------------

Third Row

Neha

↓

Run Again

Department

102

↓

Average

71666

↓

80000 >71666

True

Database repeats this for every row.

---

# Output

+--------+--------+--------------+
|Name    |Salary  |Department_ID |
+--------+--------+--------------+
|Rahul   |70000   |101           |
|Neha    |80000   |102           |
+--------+--------+--------------+

---

# Why Can't We Use a Normal SubQuery?

Normal

```sql
SELECT AVG(salary)
FROM employee;
```

Returns

One Average

↓

65000

But

Requirement

↓

Average

Per Department

Different

For Every Employee

Hence

Correlated SubQuery.

---

# Real World Example 1

HR

Employees earning more than their department average.

---

# Real World Example 2

College

Students scoring above class average.

---

# Real World Example 3

Sales

Salesperson selling above regional average.

---

# Real World Example 4

Hospital

Doctors earning above department average.

---

# Spring Boot Connection

JPQL

```java
@Query("""
SELECT e
FROM Employee e
WHERE e.salary >
(
SELECT AVG(e2.salary)
FROM Employee e2
WHERE e2.department.id = e.department.id
)
""")
```

Native Query

```java
@Query(value="""

SELECT *

FROM employee e

WHERE e.salary>

(
SELECT AVG(e2.salary)

FROM employee e2

WHERE e2.department_id=e.department_id

)

""",
nativeQuery=true)
```

---

# Performance

Normal SubQuery

↓

Runs Once

↓

Fast

-------------------------

Correlated SubQuery

↓

Runs For Every Row

↓

Can Be Slow

Large Tables

↓

Avoid if JOIN can solve it.

---

# Equivalent JOIN Query

Sometimes this can be rewritten.

```sql
SELECT
e.name,
e.salary
FROM employee e
JOIN
(
SELECT
department_id,
AVG(salary) avg_salary
FROM employee
GROUP BY department_id
) d
ON e.department_id=d.department_id
WHERE e.salary>d.avg_salary;
```

This is often faster on large datasets.

---

# Best Practices

✔ Use aliases.

✔ Index columns used for comparison.

✔ Avoid Correlated SubQueries on millions of rows.

✔ Rewrite using JOIN when possible.

---

# Common Mistakes

❌ Forgetting aliases.

Wrong

```sql
department_id=department_id
```

Correct

```sql
e2.department_id=e.department_id
```

------------------------

❌ Using Correlated SubQuery unnecessarily.

---

# Interview Questions

Q1. What is a Correlated SubQuery?

Q2. Why is it called "Correlated"?

Q3. How many times does it execute?

Answer

Once for every outer row.

Q4. Difference between Normal and Correlated SubQuery?

Q5. Which is generally faster?

Answer

Normal SubQuery

or

JOIN

Q6. Can Correlated SubQuery be replaced by JOIN?

Sometimes.

Yes.

Q7. Give one real-world example.

---

# Comparison

| Feature | Normal SubQuery | Correlated SubQuery |
|----------|-----------------|---------------------|
| Executes | Once | For every row |
| Depends on outer query | ❌ | ✅ |
| Performance | Faster | Usually slower |
| Complexity | Simple | Advanced |

---

# 📌 Summary

Correlated SubQuery

↓

Depends On Outer Query

↓

Runs For Every Row

↓

Uses Outer Table Values

↓

Useful For

Department Average

Top Student Per Class

Regional Sales

Advanced Analytics

↓

Can Be Rewritten Using JOIN