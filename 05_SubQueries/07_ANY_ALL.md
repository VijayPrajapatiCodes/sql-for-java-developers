# 📚 Lecture 7 - ANY & ALL Operator

---

# 🎯 What is ANY?

ANY means

Compare with

ANY ONE

value returned by the SubQuery.

If condition becomes TRUE for at least one value,

the row is returned.

---

# Visualization

SubQuery Returns

50000

70000

90000

Condition

salary > ANY

↓

Compare

80000 > 50000 ✅

Stop

TRUE

---

# Syntax

```sql
SELECT *
FROM employee
WHERE salary > ANY
(
SELECT salary
FROM employee
WHERE department_id = 101
);
```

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
|5   |Rohit   |90000   |103           |
+----+--------+--------+--------------+

---

# Example 1

Employees earning more than ANY employee in department 101.

Department 101 Salaries

50000

70000

Query

```sql
SELECT
name,
salary
FROM employee
WHERE salary > ANY
(
SELECT salary
FROM employee
WHERE department_id=101
);
```

Evaluation

50000

70000

Employee Salary

80000

80000 > 50000

TRUE

Result

Neha

Aman

Rohit

---

# What is ALL?

ALL means

Condition must be TRUE

for every value.

---

# Visualization

SubQuery Returns

50000

70000

90000

Condition

salary > ALL

↓

80000 > 50000 ✔

80000 > 70000 ✔

80000 > 90000 ✖

FALSE

---

# Example

Employees earning more than ALL employees in department 101.

```sql
SELECT
name,
salary
FROM employee
WHERE salary > ALL
(
SELECT salary
FROM employee
WHERE department_id=101
);
```

Department 101

50000

70000

Employee Salary

80000

80000 > 50000 ✔

80000 > 70000 ✔

Result

Neha

Rohit

---

# ANY vs ALL

| Operator | Meaning |
|----------|---------|
| ANY | At least one value satisfies the condition |
| ALL | Every value must satisfy the condition |

---

# Comparison

Suppose

SubQuery Returns

40

60

80

Condition

```sql
salary > ANY(...)
```

Means

salary > 40

OR

salary > 60

OR

salary > 80

Only one TRUE is enough.

----------------------------

Condition

```sql
salary > ALL(...)
```

Means

salary > 40

AND

salary > 60

AND

salary > 80

Every comparison must be TRUE.

---

# Supported Operators

ANY

```text
>

<

>=

<=

=

<>
```

ALL

```text
>

<

>=

<=

=

<>
```

---

# Real World Example

Amazon

Find products

costlier than ANY product

in Electronics.

--------------------------------

Bank

Find customers

having balance greater than ALL

customers in one branch.

--------------------------------

College

Students scoring more than ANY

student in CSE.

--------------------------------

Hospital

Doctors earning more than ALL

junior doctors.

---

# Spring Boot Connection

Native Query

```java
@Query(value="""

SELECT *

FROM employee

WHERE salary > ALL

(
SELECT salary

FROM employee

WHERE department_id=101

)

""",
nativeQuery=true)
```

JPQL

```java
@Query("""
SELECT e

FROM Employee e

WHERE e.salary > ALL

(
SELECT e2.salary

FROM Employee e2

WHERE e2.department.id=101

)
""")
```

---

# Performance Notes

ANY

↓

Checks until one match satisfies the condition.

----------------------------

ALL

↓

Must verify every value.

----------------------------

Database optimizers may rewrite these queries internally.

Always verify with

EXPLAIN

for large datasets.

---

# Best Practices

✔ Use ANY when one matching value is enough.

✔ Use ALL when every value must satisfy the condition.

✔ Use indexes.

✔ Test execution plans.

---

# Common Mistakes

❌ Confusing ANY with IN.

ANY compares using operators.

IN checks equality only.

-----------------------

❌ Assuming ALL behaves like MAX().

ALL compares against every returned value.

---

# Interview Questions

Q1. What is ANY?

Q2. What is ALL?

Q3. Difference between ANY and ALL?

Q4. Difference between ANY and IN?

Q5. Can ANY use > operator?

Yes.

Q6. Can ALL use < operator?

Yes.

Q7. Are ANY and ALL commonly used?

Less frequently than JOIN, EXISTS, and IN, but important to know.

---

# Difference Between IN, ANY and ALL

| Feature | IN | ANY | ALL |
|---------|----|-----|-----|
| Equality Check | ✅ | ❌ | ❌ |
| Uses >, < | ❌ | ✅ | ✅ |
| One Match Enough | ✅ | ✅ | ❌ |
| Every Match Required | ❌ | ❌ | ✅ |

---

# 📌 Summary

ANY

↓

At Least One Match

↓

Uses Comparison Operators

↓

Flexible

-----------------------

ALL

↓

Every Match

↓

Strict Comparison

↓

Advanced Filtering
