# 📚 Lecture 7 - SELF JOIN

---

# 🎯 What is SELF JOIN?

SELF JOIN means joining a table with itself.

There are not two different tables.

Only one table

↓

Used twice

↓

With different aliases.

---

# 🤔 Why Do We Need SELF JOIN?

Imagine an Employee table.

+----+--------+------------+
| id | name   | manager_id |
+----+--------+------------+
| 1  | Amit   | NULL       |
| 2  | Vijay  | 1          |
| 3  | Rahul  | 1          |
| 4  | Neha   | 2          |
+----+--------+------------+

Notice

Manager

is also an Employee.

There is no separate Manager table.

So

Employee

↓

Employee

This is a SELF JOIN.

---

# Visualization

Employee Table

        Employee

             │

manager_id → id

             │

        Employee

---

# Syntax

```sql
SELECT
e.name,
m.name
FROM employee e
SELF JOIN employee m
ON e.manager_id = m.id;
```

Wait...

There is NO keyword called SELF JOIN.

Actual syntax is

```sql
SELECT
e.name,
m.name
FROM employee e
JOIN employee m
ON e.manager_id = m.id;
```

The table is simply used twice with different aliases.

---

# Why Aliases are Required?

Wrong

```sql
SELECT *
FROM employee
JOIN employee;
```

Database becomes confused.

Which employee?

Correct

```sql
employee e

employee m
```

e

↓

Employee

m

↓

Manager

---

# SQL Example 1

Employee → Manager

```sql
SELECT
e.name AS Employee,
m.name AS Manager
FROM employee e
JOIN employee m
ON e.manager_id = m.id;
```

Output

+----------+---------+
|Employee  |Manager  |
+----------+---------+
|Vijay     |Amit     |
|Rahul     |Amit     |
|Neha      |Vijay    |
+----------+---------+

---

# SQL Example 2

Employee without Manager

```sql
SELECT
e.name
FROM employee e
LEFT JOIN employee m
ON e.manager_id = m.id
WHERE m.id IS NULL;
```

Output

Amit

Because Amit is the CEO.

He has no manager.

---

# SQL Example 3

Category Hierarchy

Category Table

+----+------------+-----------+
|id  |name        |parent_id  |
+----+------------+-----------+
|1   |Electronics |NULL       |
|2   |Mobiles     |1          |
|3   |Laptops     |1          |
|4   |Android     |2          |
+----+------------+-----------+

Query

```sql
SELECT
c.name,
p.name
FROM category c
LEFT JOIN category p
ON c.parent_id=p.id;
```

Output

Mobiles

↓

Electronics

Android

↓

Mobiles

---

# SQL Example 4

Referral System

Users

+----+--------+-------------+
|id  |name    |referred_by  |
+----+--------+-------------+
|1   |Vijay   |NULL         |
|2   |Rahul   |1            |
|3   |Neha    |2            |
+----+--------+-------------+

```sql
SELECT
u.name,
r.name
FROM users u
LEFT JOIN users r
ON u.referred_by=r.id;
```

---

# Internal Working

Employee

↓

Read Vijay

↓

manager_id = 1

↓

Search Employee Again

↓

id =1

↓

Found Amit

↓

Return

Employee

Vijay

Manager

Amit

---

# 🌍 Real World Examples

Company

Employee

↓

Manager

--------------------------

Amazon

Category

↓

Parent Category

--------------------------

Facebook

Comments

↓

Parent Comment

--------------------------

Bank

Employee

↓

Supervisor

--------------------------

MLM

Member

↓

Sponsor

---

# ☕ Spring Boot Connection

Entity

```java
@Entity
public class Employee{

    @Id
    private Long id;

    private String name;

    @ManyToOne
    @JoinColumn(name="manager_id")
    private Employee manager;

}
```

Manager

↓

Employee

Self Reference

---

# Generated SQL

```sql
SELECT
e.name,
m.name
FROM employee e
LEFT JOIN employee m
ON e.manager_id=m.id;
```

---

# Best Practices

✔ Always use aliases.

✔ Use meaningful alias names.

Example

e

Employee

m

Manager

✔ Prefer LEFT JOIN

because CEO has NULL manager.

---

# Performance Notes

SELF JOIN

↓

Indexes on id

manager_id

↓

Fast Query

Without indexes

↓

Slow search

---

# Common Mistakes

❌ Forgetting aliases.

❌ Joining wrong columns.

Wrong

```sql
e.id = m.id
```

Correct

```sql
e.manager_id = m.id
```

❌ Using INNER JOIN when CEO has NULL manager.

Better

LEFT JOIN

---

# Interview Questions

Q1. What is SELF JOIN?

Q2. Does SQL have a SELF JOIN keyword?

Q3. Why are aliases mandatory?

Q4. Give real-world examples of SELF JOIN.

Q5. Difference between SELF JOIN and INNER JOIN?

Q6. Why is LEFT JOIN preferred in SELF JOIN?

Q7. Can SELF JOIN be performed multiple times?

Answer

Yes.

---

# 📌 Summary

SELF JOIN

↓

One Table

↓

Used Twice

↓

Aliases

↓

Relationship Inside Same Table

↓

Manager

Parent

Referral

Comments

Hierarchy