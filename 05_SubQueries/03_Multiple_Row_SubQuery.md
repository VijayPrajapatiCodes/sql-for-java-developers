# 📚 Lecture 3 - Multiple Row SubQuery

---

# 🎯 What is a Multiple Row SubQuery?

A Multiple Row SubQuery returns more than one row.

Example

Department Table

+---------------+-----------+
|department_id  |location   |
+---------------+-----------+
|101            |Delhi      |
|102            |Delhi      |
|103            |Mumbai     |
|104            |Delhi      |
+---------------+-----------+

Query

```sql
SELECT department_id
FROM department
WHERE location='Delhi';
```

Output

101

102

104

Three rows returned.

Therefore

↓

Multiple Row SubQuery

---

# Visualization

Outer Query

↓

Needs Multiple Values

↓

Runs Inner Query

↓

101

102

104

↓

Compare Every Employee

↓

Return Result

---

# Example Database

Employee

+----+--------+---------------+
|id  |name    |department_id  |
+----+--------+---------------+
|1   |Vijay   |101            |
|2   |Rahul   |102            |
|3   |Neha    |103            |
|4   |Aman    |104            |
+----+--------+---------------+

Department

+---------------+-----------+
|department_id  |location   |
+---------------+-----------+
|101            |Delhi      |
|102            |Delhi      |
|103            |Mumbai     |
|104            |Delhi      |
+---------------+-----------+

---

# ❌ Wrong Query

```sql
SELECT *
FROM employee
WHERE department_id=
(
SELECT department_id
FROM department
WHERE location='Delhi'
);
```

Output

ERROR

Subquery returns more than one row

Why?

Because

department_id =

expects

ONE value

But

SubQuery returned

101

102

104

Three values.

---

# ✅ Correct Query

Use

IN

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

Output

Vijay

Rahul

Aman

---

# Why IN Works?

IN means

Match ANY value from the list.

Example

```sql
WHERE department_id IN
(
101,
102,
104
)
```

Same as

```sql
WHERE department_id=101

OR department_id=102

OR department_id=104
```

---

# NOT IN

Find employees

NOT working in Delhi.

```sql
SELECT *
FROM employee
WHERE department_id NOT IN
(
SELECT department_id
FROM department
WHERE location='Delhi'
);
```

Output

Neha

---

# IN vs =

| Operator | Works With |
|-----------|------------|
| = | Single Row |
| IN | Multiple Rows |
| > | Single Row |
| < | Single Row |
| >= | Single Row |
| <= | Single Row |
| NOT IN | Multiple Rows |

---

# Internal Working

Step 1

Inner Query

```sql
SELECT department_id
FROM department
WHERE location='Delhi';
```

Returns

101

102

104

↓

Outer Query

```sql
WHERE department_id
IN
(
101,
102,
104
)
```

↓

Database compares every employee.

↓

Returns matching rows.

---

# Real World Example 1

Amazon

Find products

belonging to categories

Electronics

Mobiles

Laptops

```sql
SELECT *
FROM products
WHERE category_id IN
(
SELECT category_id
FROM category
WHERE parent='Electronics'
);
```

---

# Real World Example 2

College

Find students

from CSE and IT.

---

# Real World Example 3

Hospital

Find doctors

working in Delhi branches.

---

# Real World Example 4

Bank

Find customers

having accounts in premium branches.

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

""",
nativeQuery=true)
```

JPQL

```java
@Query("""
SELECT e

FROM Employee e

WHERE e.department.id IN

(
SELECT d.id

FROM Department d

WHERE d.location='Delhi'

)
""")
```

---

# Performance Notes

IN

↓

Fast

for small and medium result sets.

Large datasets

↓

Consider

EXISTS

or

JOIN

for better performance.

---

# Common Mistakes

❌ Using =

when SubQuery returns multiple rows.

Wrong

```sql
WHERE department_id=
(
SELECT department_id
FROM department
)
```

Correct

```sql
WHERE department_id IN
(
SELECT department_id
FROM department
)
```

---------------------------

❌ Forgetting brackets.

---------------------------

❌ Mixing data types.

---

# Interview Questions

Q1. What is a Multiple Row SubQuery?

Q2. Which operator is used?

Answer

IN

NOT IN

Q3. Why does = fail?

Answer

Because = expects only one value.

Q4. Difference between = and IN?

Q5. What does NOT IN do?

Q6. Which is faster?

IN

JOIN

or

EXISTS?

Answer

Depends on data size and optimizer.

---

# 📌 Summary

Multiple Row SubQuery

↓

Returns Multiple Values

↓

Uses

IN

NOT IN

↓

Never use

=

↓

Fixes

Subquery returns more than one row

↓

Very Common

Spring Boot

Reporting

Analytics