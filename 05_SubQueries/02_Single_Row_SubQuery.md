# 📚 Lecture 2 - Single Row SubQuery

---

# 🎯 What is a Single Row SubQuery?

A Single Row SubQuery returns exactly one row.

Usually it returns one value.

Example

```
65000

or

101

or

'Amit'
```

This value is then used by the outer query.

---

# Visualization

Outer Query

↓

Needs One Value

↓

Runs Inner Query

↓

Gets One Value

↓

Compares Every Row

↓

Returns Result

---

# Example Table

Employee

+----+--------+--------+---------------+
|ID  |Name    |Salary  |Department_ID  |
+----+--------+--------+---------------+
|1   |Vijay   |50000   |101            |
|2   |Rahul   |70000   |101            |
|3   |Neha    |80000   |102            |
|4   |Aman    |60000   |102            |
+----+--------+--------+---------------+

---

# Example 1

Find employee having highest salary.

Step 1

```sql
SELECT MAX(salary)
FROM employee;
```

Output

80000

Step 2

```sql
SELECT *
FROM employee
WHERE salary =
(
SELECT MAX(salary)
FROM employee
);
```

Output

Neha

---

# Internal Working

Database

↓

Run Inner Query

↓

MAX(salary)

↓

80000

↓

Outer Query

↓

salary = 80000

↓

Return Neha

---

# Example 2

Employees earning more than average salary

```sql
SELECT
name,
salary
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);
```

Output

Rahul

Neha

---

# Example 3

Employees earning less than average salary

```sql
SELECT
name,
salary
FROM employee
WHERE salary <
(
SELECT AVG(salary)
FROM employee
);
```

Output

Vijay

Aman

---

# Example 4

Find employee with minimum salary

```sql
SELECT *
FROM employee
WHERE salary =
(
SELECT MIN(salary)
FROM employee
);
```

---

# Example 5

Employees from department 101

```sql
SELECT *
FROM employee
WHERE department_id =
(
SELECT department_id
FROM employee
WHERE name='Rahul'
);
```

Inner Query

↓

101

Outer Query

↓

department_id=101

Output

Vijay

Rahul

---

# Comparison Operators

Single Row SubQuery supports

```text
=

!=

>

<

>=

<=
```

Example

```sql
SELECT *
FROM employee
WHERE salary>=
(
SELECT AVG(salary)
FROM employee
);
```

---

# Aggregate Functions Used

MAX()

MIN()

AVG()

COUNT()

SUM()

These usually return one value.

Hence

Single Row SubQuery.

---

# Real World Example

Bank

Find customer

having highest balance.

```sql
SELECT *
FROM customer
WHERE balance=
(
SELECT MAX(balance)
FROM customer
);
```

---

Hospital

Find doctor

earning highest salary.

---

College

Find topper.

---

Amazon

Find most expensive product.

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

WHERE e.salary=
(
SELECT MAX(e2.salary)

FROM Employee e2
)
""")
```

---

# Performance Notes

Good

MAX()

AVG()

MIN()

↓

One Value

↓

Fast

Bad

Using subquery repeatedly when JOIN is enough.

---

# Common Mistakes

❌ Returning multiple rows accidentally.

Wrong

```sql
SELECT *
FROM employee
WHERE department_id=
(
SELECT department_id
FROM employee
);
```

This returns many rows.

Database Error

```
Subquery returns more than one row
```

Correct

Use

IN

instead of

=

when multiple rows are possible.

---

# Interview Questions

Q1. What is a Single Row SubQuery?

Q2. Which operators work with Single Row SubQueries?

Q3. Which aggregate functions usually produce Single Row SubQueries?

Q4. What happens if a Single Row SubQuery returns multiple rows?

Q5. How do you fix "Subquery returns more than one row"?

Answer

Use

IN

or rewrite the query.

Q6. Difference between Single Row and Multiple Row SubQuery?

---

# 📌 Summary

Single Row SubQuery

↓

Returns One Value

↓

Outer Query Uses That Value

↓

Uses

=

>

<

>=

<=

↓

Mostly Used With

MAX

MIN

AVG

COUNT

SUM