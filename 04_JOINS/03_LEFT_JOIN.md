# 📚 Lecture 3 - LEFT JOIN

---

# 🎯 What is LEFT JOIN?

LEFT JOIN returns:

✔ All rows from the Left Table

+

✔ Matching rows from the Right Table

If no matching row exists,

Right table columns become NULL.

---

# 🤔 Why Do We Need LEFT JOIN?

Employee Table

+----+--------+---------------+
| id | name   | department_id |
+----+--------+---------------+
| 1  | Vijay  | 101           |
| 2  | Rahul  | 102           |
| 3  | Aman   | 101           |
| 4  | Neha   | 105           |
+----+--------+---------------+

Department Table

+---------------+----------------+
| department_id | department_name|
+---------------+----------------+
| 101           | IT             |
| 102           | HR             |
| 103           | Finance        |
+---------------+----------------+

Notice

Department 105

doesn't exist.

INNER JOIN

↓

Neha disappears.

LEFT JOIN

↓

Neha remains.

Department becomes NULL.

---

# Result

+--------+------------+
| Name   | Department |
+--------+------------+
| Vijay  | IT         |
| Rahul  | HR         |
| Aman   | IT         |
| Neha   | NULL       |
+--------+------------+

---

# Syntax

```sql
SELECT columns
FROM employee e
LEFT JOIN department d
ON e.department_id=d.department_id;
```

---

# Internal Working

Employee Table

↓

Read First Row

↓

Find Matching Department

↓

Found?

↓

Yes

↓

Merge Data

--------------------------

Next Employee

↓

Department 105

↓

Found?

↓

No

↓

Still Return Employee

↓

Department = NULL

---

# Visualization

Employee

101

↓

Department

101

↓

Match

↓

Output

------------------------

Employee

105

↓

Department

Not Found

↓

Employee Returned

Department = NULL

---

# SQL Example 1

Employee with Department

```sql
SELECT
e.name,
d.department_name
FROM employee e
LEFT JOIN department d
ON e.department_id=d.department_id;
```

Output

| Name | Department |
|------|------------|
| Vijay | IT |
| Rahul | HR |
| Aman | IT |
| Neha | NULL |

---

# SQL Example 2

Find Employees Without Department

```sql
SELECT
e.name
FROM employee e
LEFT JOIN department d
ON e.department_id=d.department_id
WHERE d.department_id IS NULL;
```

Output

| Name |
|------|
| Neha |

This is one of the most common interview questions.

---

# SQL Example 3

Employee + Salary

Employee

+----+--------+
| id | name   |
+----+--------+
|1|Vijay|
|2|Rahul|
|3|Aman|
|4|Neha|
+----+--------+

Salary

+----+--------+
| id | salary |
+----+--------+
|1|40000|
|2|35000|
|3|50000|
+----+--------+

```sql
SELECT
e.name,
s.salary
FROM employee e
LEFT JOIN salary s
ON e.id=s.id;
```

Output

| Name | Salary |
|------|--------|
| Vijay | 40000 |
| Rahul | 35000 |
| Aman | 50000 |
| Neha | NULL |

---

# INNER JOIN vs LEFT JOIN

INNER JOIN

✔ Only Matching Rows

LEFT JOIN

✔ All Left Rows

✔ Matching Right Rows

✔ NULL if no match

---

# 🧠 Venn Diagram

LEFT TABLE

```
 _____________
|#############\____
|#############     )
|#############/----'
|____________/
```

The shaded area represents **all rows from the left table**, including matched and unmatched rows.

---

# 🌍 Real World Examples

Amazon

Customers

↓

Orders

LEFT JOIN

Show every customer,

even if they have never placed an order.

--------------------------

School

Students

↓

Library Books

LEFT JOIN

Show every student,

even if no book is issued.

--------------------------

Hospital

Doctors

↓

Appointments

LEFT JOIN

Show every doctor,

even if no appointment exists.

--------------------------

Bank

Customers

↓

Loans

LEFT JOIN

Show all customers,

even those without loans.

---

# ☕ Spring Boot Connection

Entities

```java
@Entity
class Employee{

    @ManyToOne
    private Department department;

}
```

JPQL

```java
@Query("""
SELECT e.name,
d.departmentName
FROM Employee e
LEFT JOIN e.department d
""")
List<Object[]> report();
```

Generated SQL

```sql
SELECT
e.name,
d.department_name
FROM employee e
LEFT JOIN department d
ON e.department_id=d.department_id;
```

---

# 💡 Best Practices

✔ Use LEFT JOIN when all records from the left table are required.

✔ Use IS NULL to find missing relationships.

✔ Index join columns.

✔ Select only required columns.

---

# ⚠ Common Mistakes

❌ Confusing LEFT JOIN with INNER JOIN.

LEFT JOIN returns unmatched rows.

INNER JOIN ignores them.

--------------------------

❌ Writing

```sql
WHERE department_name='IT'
```

after LEFT JOIN.

This removes NULL rows and makes the result behave like an INNER JOIN.

Instead, understand whether you really want to exclude unmatched rows.

--------------------------

❌ Forgetting ON clause.

Produces a Cartesian Product.

---

# 🎯 Interview Questions

Q1. What is LEFT JOIN?

Q2. Difference between INNER JOIN and LEFT JOIN?

Q3. What happens when no matching row exists?

Q4. Why does LEFT JOIN return NULL values?

Q5. How do you find rows without matching records?

Q6. Which table's rows are always returned?

Q7. Can LEFT JOIN return all rows from the right table?

Answer:

No.

Only from the Left Table.

---

# 📌 Summary

LEFT JOIN

↓

All Left Rows

↓

Matching Right Rows

↓

No Match?

↓

NULL

↓

Final Result