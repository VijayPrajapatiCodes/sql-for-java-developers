# 📚 Lecture 5 - Nested SubQuery

---

# 🎯 What is a Nested SubQuery?

A Nested SubQuery is a subquery that contains another subquery.

Structure

Outer Query

↓

SubQuery

↓

Another SubQuery

There can be multiple levels.

---

# Visualization

Outer Query

↓

Inner Query

↓

Another Inner Query

↓

Final Result

---

# Example Database

Employee

+----+--------+--------+--------------+
|id  |name    |salary  |department_id |
+----+--------+--------+--------------+
|1   |Vijay   |50000   |101           |
|2   |Rahul   |70000   |101           |
|3   |Neha    |80000   |102           |
|4   |Aman    |60000   |102           |
|5   |Rohit   |75000   |103           |
+----+--------+--------+--------------+

Department

+--------------+-----------+
|department_id |location   |
+--------------+-----------+
|101           |Delhi      |
|102           |Lucknow    |
|103           |Delhi      |
+--------------+-----------+

---

# Problem

Find employees working in departments located in Delhi
whose salary is above the company average.

This requires multiple steps.

---

# Step 1

Average Salary

```sql
SELECT AVG(salary)
FROM employee;
```

Output

67000

---

# Step 2

Delhi Departments

```sql
SELECT department_id
FROM department
WHERE location='Delhi';
```

Output

101

103

---

# Final Nested Query

```sql
SELECT *
FROM employee
WHERE department_id IN
(
    SELECT department_id
    FROM department
    WHERE location='Delhi'
)
AND salary >
(
    SELECT AVG(salary)
    FROM employee
);
```

Output

Rahul

Rohit

---

# Example 2

Most Expensive Product

Category

↓

Electronics

↓

Products

↓

Maximum Price

```sql
SELECT *
FROM products
WHERE price=
(
SELECT MAX(price)
FROM products
WHERE category_id=
(
SELECT category_id
FROM category
WHERE category_name='Electronics'
)
);
```

---

# Example 3

Highest Paid Employee in HR Department

```sql
SELECT *
FROM employee
WHERE salary=
(
SELECT MAX(salary)
FROM employee
WHERE department_id=
(
SELECT department_id
FROM department
WHERE department_name='HR'
)
);
```

---

# Execution Flow

Database starts from the deepest query.

Example

```sql
SELECT *
FROM employee
WHERE department_id=
(
SELECT department_id
FROM department
WHERE department_name=
(
SELECT department_name
FROM department
WHERE department_id=101
)
);
```

Execution

Deepest Query

↓

department_name='IT'

↓

Second Query

↓

department_id=101

↓

Outer Query

↓

Employee Records

---

# Three Level Nested Query

```sql
SELECT *
FROM employee
WHERE department_id=
(
SELECT department_id
FROM department
WHERE manager_id=
(
SELECT manager_id
FROM manager
WHERE manager_name='Amit'
)
);
```

Execution

Level 3

↓

Level 2

↓

Level 1

↓

Final Result

---

# Real World Example 1

Amazon

Find products

↓

Belonging to categories

↓

Managed by seller

↓

From Delhi

---

# Real World Example 2

Bank

Customers

↓

Accounts

↓

Branch

↓

Region

↓

North India

---

# Real World Example 3

Hospital

Doctors

↓

Department

↓

Hospital

↓

City

---

# Spring Boot Connection

Native Query

```java
@Query(value="""

SELECT *

FROM employee

WHERE department_id IN

(
SELECT department_id

FROM department

WHERE location='Delhi'

)

AND salary>

(
SELECT AVG(salary)

FROM employee

)

""",
nativeQuery=true)
```

---

# Performance Notes

Nested Queries

↓

Easy to write

↓

Can become slow

↓

If deeply nested

↓

Rewrite using JOIN when possible.

---

# JOIN Version

```sql
SELECT
e.name,
e.salary,
d.location
FROM employee e
JOIN department d
ON e.department_id=d.department_id
WHERE d.location='Delhi'
AND e.salary>
(
SELECT AVG(salary)
FROM employee
);
```

Even faster versions may use JOIN + GROUP BY depending on the requirement.

---

# Best Practices

✔ Avoid unnecessary nesting.

✔ Use aliases.

✔ Use indexes.

✔ Rewrite very deep nesting using JOIN.

✔ Test performance with EXPLAIN.

---

# Common Mistakes

❌ Too many nested levels.

❌ Forgetting brackets.

❌ Returning multiple rows where one value is expected.

❌ No aliases in complex queries.

---

# Interview Questions

Q1. What is a Nested SubQuery?

Q2. How many levels can be nested?

Answer

SQL databases allow multiple levels, but practical limits depend on the database engine and readability.

Q3. Which query executes first?

Answer

The deepest subquery.

Q4. Can Nested SubQueries be rewritten using JOIN?

Yes, in many cases.

Q5. Why should excessive nesting be avoided?

Because it can reduce readability and may affect performance.

Q6. Difference between Correlated and Nested SubQuery?

Nested

↓

Independent

Correlated

↓

Depends on outer query.

---

# Comparison

| Feature | Nested SubQuery | Correlated SubQuery |
|----------|-----------------|---------------------|
| Depends on Outer Query | ❌ | ✅ |
| Executes | Inside-Out | Once per outer row |
| Performance | Usually Better | Usually Slower |
| Complexity | Medium | High |

---

# 📌 Summary

Nested SubQuery

↓

SubQuery Inside SubQuery

↓

Deepest Query Executes First

↓

Useful for Complex Filtering

↓

Enterprise Reports

↓

Can Often Be Rewritten Using JOIN