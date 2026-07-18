
# 📚 Lecture 8 - SubQuery vs JOIN

---

# 🎯 What is JOIN?

JOIN combines rows from two or more tables.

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
ON e.department_id = d.department_id;
```

Output

+--------+------------+
| Name   | Department |
+--------+------------+
| Vijay  | IT         |
| Rahul  | HR         |
| Neha   | Finance    |
+--------+------------+

---

# 🎯 What is a SubQuery?

A SubQuery is a query inside another query.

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

Output

Employees earning above average salary.

---

# Visualization

JOIN

Employee

↓

Department

↓

One Combined Table

-----------------------------

SubQuery

Inner Query

↓

Result

↓

Outer Query

↓

Final Output

---

# Example 1

Display Employee Name with Department Name.

JOIN Solution

```sql
SELECT
e.name,
d.department_name
FROM employee e
JOIN department d
ON e.department_id = d.department_id;
```

SubQuery Solution

```sql
SELECT
name,
(
SELECT department_name
FROM department d
WHERE d.department_id=e.department_id
)
FROM employee e;
```

Both produce same result.

But

JOIN

is easier to read.

---

# Example 2

Employees earning above average salary.

JOIN

Possible

but more complex.

SubQuery

Simple

```sql
SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);
```

Winner

SubQuery

---

# Example 3

Department Wise Average Salary

JOIN

```sql
SELECT
d.department_name,
AVG(e.salary)
FROM employee e
JOIN department d
ON e.department_id=d.department_id
GROUP BY d.department_name;
```

SubQuery

Possible

but difficult.

Winner

JOIN

---

# Execution

JOIN

↓

Optimizer builds execution plan

↓

Reads tables

↓

Matches rows

↓

Returns Result

---------------------------------

SubQuery

↓

Runs Inner Query

↓

Returns Result

↓

Outer Query Uses Result

---------------------------------

Correlated SubQuery

↓

Runs Once Per Row

↓

May Be Slower

---

# Performance Comparison

Small Tables

JOIN

≈

SubQuery

Almost Same

---------------------------------

Large Tables

JOIN

Usually Faster

Especially

Multiple Tables

---------------------------------

Correlated SubQuery

Usually Slowest

Because

Runs Again

and Again

---

# Readability

JOIN

Best

For Reports

--------------------------

SubQuery

Best

For

Filtering

Aggregations

Nested Logic

---

# Spring Boot Examples

JOIN

JPQL

```java
@Query("""
SELECT e

FROM Employee e

JOIN e.department d

WHERE d.location='Delhi'
""")
```

SubQuery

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

# Real World

Amazon

Order Details

JOIN

----------------------------

Bank

Highest Balance

SubQuery

----------------------------

Hospital

Patient Report

JOIN

----------------------------

College

Students Above Average

SubQuery

---

# When Should You Use JOIN?

✔ Reports

✔ Dashboards

✔ APIs

✔ Multiple Tables

✔ Related Data

---

# When Should You Use SubQuery?

✔ Average

✔ Maximum

✔ Minimum

✔ Filtering

✔ Nested Logic

---

# Best Practices

✔ JOIN for combining tables.

✔ SubQuery for calculations.

✔ Avoid Correlated SubQuery when JOIN can solve it.

✔ Use indexes.

✔ Always test using EXPLAIN.

---

# Common Mistakes

❌ Using SubQuery everywhere.

❌ Using JOIN for simple filtering.

❌ No indexes.

❌ SELECT *

---

# Interview Questions

Q1.

Difference between JOIN and SubQuery?

---

Q2.

Which is faster?

Answer

Usually JOIN.

---

Q3.

Can JOIN replace SubQuery?

Sometimes.

---

Q4.

Can SubQuery replace JOIN?

Sometimes.

---

Q5.

Which is used more in Spring Boot?

JOIN.

---

Q6.

Which is easier for reports?

JOIN.

---

Q7.

Which is easier for filtering?

SubQuery.

---

# Comparison Table

| Feature | JOIN | SubQuery |
|----------|------|----------|
| Combine Tables | ✅ | ❌ |
| Query Inside Query | ❌ | ✅ |
| Best For Reports | ✅ | ❌ |
| Best For Filtering | ❌ | ✅ |
| Multiple Tables | Excellent | Difficult |
| Correlated Logic | ❌ | ✅ |
| Performance | Usually Better | Depends |
| Spring Boot Usage | Very High | High |

---

# 📌 Decision Tree

Need Data From Multiple Tables?

↓

YES

↓

Use JOIN

---------------------------

Need Calculation?

↓

YES

↓

Use SubQuery

---------------------------

Need Department Average?

↓

Correlated SubQuery

or

JOIN + GROUP BY

---------------------------

Need Dashboard?

↓

JOIN

---------------------------

Need Analytics?

↓

JOIN + GROUP BY

or

SubQuery

depending on requirement.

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

--------------------------------

SubQuery

↓

Filtering

↓

Calculations

↓

Average

↓

Maximum

↓

Nested Logic

--------------------------------

Best Backend Developers

↓

Know Both

↓

Choose Correctly