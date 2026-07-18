# 📚 Lecture 1 - Introduction to SubQueries

---

# 🎯 What is a SubQuery?

A SubQuery is a query written inside another SQL query.

It is also called

✔ Inner Query

✔ Nested Query

The inner query executes first.

Its result is then used by the outer query.

---

# Visualization

Outer Query

↓

Needs Some Data

↓

Runs Inner Query

↓

Gets Result

↓

Uses Result

↓

Displays Final Output

---

# Simple Example

Question

Find employees earning more than the average salary.

Can we directly write

Average Salary = ?

No.

First SQL must calculate

Average Salary

Then compare every employee.

This is where SubQuery helps.

---

Employee Table

+----+--------+--------+
|ID  |Name    |Salary  |
+----+--------+--------+
|1   |Vijay   |50000   |
|2   |Rahul   |70000   |
|3   |Aman    |60000   |
|4   |Neha    |80000   |
+----+--------+--------+

---

Step 1

Calculate Average Salary

```sql
SELECT AVG(salary)
FROM employee;
```

Output

65000

---

Step 2

Use it inside another query.

```sql
SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);
```

Result

Rahul

Neha

---

# How SQL Executes a SubQuery

Database

↓

Runs Inner Query

↓

AVG(salary)

↓

65000

↓

Outer Query

↓

salary > 65000

↓

Final Result

Visualization

```
SELECT *

↓

WHERE salary >

↓

(SELECT AVG(salary))

↓

65000

↓

Compare Every Row

↓

Return Matching Rows
```

---

# Types of SubQueries

1️⃣ Single Row SubQuery

Returns only one row.

Example

AVG()

MAX()

MIN()

COUNT()

---

2️⃣ Multiple Row SubQuery

Returns multiple rows.

Uses

IN

ANY

ALL

---

3️⃣ Correlated SubQuery

Runs once for every row of the outer query.

Most advanced type.

---

4️⃣ Nested SubQuery

SubQuery inside another SubQuery.

---

# Where Can We Use SubQueries?

✔ WHERE

✔ SELECT

✔ FROM

✔ HAVING

✔ INSERT

✔ UPDATE

✔ DELETE

---

# Example in WHERE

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

# Example in SELECT

```sql
SELECT
name,
(
SELECT AVG(salary)
FROM employee
) AS average_salary
FROM employee;
```

---

# Example in FROM

```sql
SELECT *
FROM
(
SELECT *
FROM employee
WHERE salary>50000
) AS high_salary;
```

Alias is mandatory when using a subquery in FROM.

---

# Example in HAVING

```sql
SELECT
department_id,
AVG(salary)
FROM employee
GROUP BY department_id
HAVING AVG(salary)>
(
SELECT AVG(salary)
FROM employee
);
```

---

# Example in INSERT

```sql
INSERT INTO bonus_employee(name,salary)

SELECT
name,
salary
FROM employee
WHERE salary>
(
SELECT AVG(salary)
FROM employee
);
```

---

# Example in UPDATE

```sql
UPDATE employee
SET bonus=5000
WHERE salary>
(
SELECT AVG(salary)
FROM employee
);
```

---

# Example in DELETE

```sql
DELETE FROM employee
WHERE salary<
(
SELECT AVG(salary)
FROM employee
);
```

---

# Real World Examples

Amazon

Find customers

whose orders are above average.

------------------------

Hospital

Find doctors

earning highest salary.

------------------------

College

Students

scoring above class average.

------------------------

Bank

Customers

having balance above average.

---

# Spring Boot Connection

Native Query

```java
@Query(value="""

SELECT *

FROM employee

WHERE salary>

(
SELECT AVG(salary)

FROM employee

)

""",
nativeQuery=true)
```

JPQL

```java
@Query("""
SELECT e

FROM Employee e

WHERE e.salary>

(
SELECT AVG(e2.salary)

FROM Employee e2

)
""")
```

---

# Best Practices

✔ Use meaningful aliases.

✔ Keep SubQueries simple.

✔ Prefer JOIN when it makes the query clearer.

✔ Index filtering columns.

---

# Common Mistakes

❌ Forgetting brackets.

Wrong

SELECT *
FROM employee
WHERE salary>

SELECT AVG(salary)

Correct

WHERE salary >
(
SELECT AVG(salary)
FROM employee
);

--------------------------

❌ Forgetting alias in FROM SubQuery.

Wrong

```sql
SELECT *
FROM
(
SELECT *
FROM employee
);
```

Correct

```sql
SELECT *
FROM
(
SELECT *
FROM employee
) AS emp;
```

---

# Interview Questions

Q1. What is a SubQuery?

Q2. Why is it called a Nested Query?

Q3. Which query executes first?

Q4. Where can SubQueries be used?

Q5. Can SubQueries be used in UPDATE?

Q6. Can SubQueries be used in DELETE?

Q7. Difference between JOIN and SubQuery?

---

# 📌 Summary

SubQuery

↓

Query Inside Query

↓

Inner Query Executes First

↓

Outer Query Uses Result

↓

Filtering

↓

Reporting

↓

Analytics

↓

Spring Boot Native Queries