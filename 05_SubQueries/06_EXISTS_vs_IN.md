# 📚 Lecture 6 - EXISTS vs IN

---

# 🎯 What is EXISTS?

EXISTS checks whether the subquery returns at least one row.

If one row exists

↓

Returns TRUE

If no row exists

↓

Returns FALSE

Important

EXISTS does NOT care about the actual values.

It only checks

"Is there at least one matching row?"

---

# Visualization

Outer Query

↓

Run SubQuery

↓

Found One Row?

↓

YES

↓

Return TRUE

↓

Stop Searching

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
|104            |Lucknow    |
+---------------+-----------+

---

# EXISTS Example

Find employees whose department exists.

```sql
SELECT
e.name
FROM employee e
WHERE EXISTS
(
SELECT 1
FROM department d
WHERE d.department_id=e.department_id
);
```

Output

Vijay

Rahul

Neha

Aman

---

# Why SELECT 1?

Many beginners ask

Why not

```sql
SELECT *
```

or

```sql
SELECT department_id
```

Answer

Because

EXISTS

doesn't need data.

It only checks whether at least one row exists.

So

```sql
SELECT 1
```

is a common convention.

Database ignores the value.

It only checks

Row Exists?

YES

↓

TRUE

---

# Internal Working

Employee

↓

Vijay

↓

Search Department

↓

Found

↓

Stop

↓

Next Employee

Rahul

↓

Found

↓

Stop

Database stops searching after the first match.

---

# What is IN?

IN compares values.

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

Inner Query

↓

Returns

101

102

Outer Query

↓

Compares values.

---

# Difference

EXISTS

↓

Checks

Rows

Exist?

-------------------------

IN

↓

Checks

Values

Match?

---

# EXISTS vs IN

| Feature | EXISTS | IN |
|----------|--------|----|
| Checks | Row existence | Values |
| Stops after first match | ✅ | ❌ |
| Large datasets | Better | Can become slower |
| Small datasets | Good | Good |
| Correlated Query | Excellent | Less common |

---

# Example

Using IN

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

Using EXISTS

```sql
SELECT *
FROM employee e
WHERE EXISTS
(
SELECT 1
FROM department d
WHERE d.department_id=e.department_id
AND d.location='Delhi'
);
```

Same Result

Different Execution

---

# What is NOT EXISTS?

Returns rows where

NO matching row exists.

Example

Employees

without departments

```sql
SELECT
e.name
FROM employee e
WHERE NOT EXISTS
(
SELECT 1
FROM department d
WHERE d.department_id=e.department_id
);
```

---

# Real World Example

Amazon

Show products

having inventory.

```sql
SELECT *
FROM product p
WHERE EXISTS
(
SELECT 1
FROM inventory i
WHERE i.product_id=p.product_id
);
```

---

Hospital

Doctors

having appointments.

---

Bank

Customers

having transactions.

---

College

Students

having attendance records.

---

# Spring Boot Connection

Native Query

```java
@Query(value="""

SELECT *

FROM employee e

WHERE EXISTS

(
SELECT 1

FROM department d

WHERE d.department_id=e.department_id

)

""",
nativeQuery=true)
```

JPQL

```java
@Query("""
SELECT e

FROM Employee e

WHERE EXISTS
(
SELECT d

FROM Department d

WHERE d.id=e.department.id

)
""")
```

---

# Performance

IN

↓

Loads values

↓

Compares

Every Value

-------------------------

EXISTS

↓

Checks First Match

↓

Stops

↓

Usually Better

On Large Tables

---

# Best Practices

✔ Use EXISTS for existence checks.

✔ Use IN for small value lists.

✔ Index foreign keys.

✔ Test queries using EXPLAIN.

---

# Common Mistakes

❌ Using IN on millions of rows without testing.

❌ Using EXISTS when you actually need returned values.

❌ Forgetting indexes.

---

# Interview Questions

Q1. What is EXISTS?

Q2. Difference between EXISTS and IN?

Q3. Why do we use SELECT 1 inside EXISTS?

Q4. What is NOT EXISTS?

Q5. Which is faster on large tables?

Answer

Usually EXISTS.

Q6. Can EXISTS stop after the first match?

Yes.

Q7. When should you prefer IN?

Small result sets or static value lists.

---

# Comparison

| Feature | EXISTS | IN |
|----------|--------|----|
| Checks | Row Exists | Value Match |
| Returns Values | ❌ | ❌ |
| Stops Early | ✅ | ❌ |
| Large Data | Better | Sometimes Slower |
| Correlated Queries | Excellent | Less Suitable |

---

# 📌 Summary

EXISTS

↓

Checks Row Exists

↓

Stops On First Match

↓

Good For Large Data

↓

Performance Friendly

----------------------------

IN

↓

Checks Values

↓

Compares Whole List

↓

Good For Small Data

↓

Easy To Read