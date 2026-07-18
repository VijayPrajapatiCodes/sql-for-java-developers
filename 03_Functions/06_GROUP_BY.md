# 📚 Lecture 6 - GROUP BY

---

# 🎯 What is GROUP BY?

GROUP BY is used to group rows having the same value into a single group.

Then Aggregate Functions work on each group separately.

Think like this:

Without GROUP BY

↓

Entire Table

↓

One Result

--------------------------

With GROUP BY

↓

Table divided into groups

↓

One Result per Group

---

# 🤔 Why Do We Need GROUP BY?

Employee Table

+----+--------+------------+--------+
| id | name   | department | salary |
+----+--------+------------+--------+
| 1  | Vijay  | IT         | 40000  |
| 2  | Rahul  | HR         | 35000  |
| 3  | Aman   | IT         | 50000  |
| 4  | Neha   | HR         | 45000  |
| 5  | Karan  | IT         | 60000  |
+----+--------+------------+--------+

Question

Average salary of IT?

Average salary of HR?

Total salary of each department?

Number of employees in each department?

Without GROUP BY

Impossible.

---

# Syntax

```sql
SELECT column_name,
       AGGREGATE_FUNCTION(column)
FROM table_name
GROUP BY column_name;
```

---

# Example 1

Count Employees in Each Department

```sql
SELECT department,
COUNT(*)
FROM employee
GROUP BY department;
```

Output

| Department | Count |
|------------|------:|
| IT | 3 |
| HR | 2 |

---

# Example 2

Average Salary

```sql
SELECT department,
AVG(salary)
FROM employee
GROUP BY department;
```

Output

| Department | Average Salary |
|------------|---------------:|
| IT | 50000 |
| HR | 40000 |

---

# Example 3

Maximum Salary

```sql
SELECT department,
MAX(salary)
FROM employee
GROUP BY department;
```

---

# Example 4

Minimum Salary

```sql
SELECT department,
MIN(salary)
FROM employee
GROUP BY department;
```

---

# Example 5

Total Salary

```sql
SELECT department,
SUM(salary)
FROM employee
GROUP BY department;
```

---

# 🧠 Internal Working

Employee Table

↓

GROUP BY department

↓

IT Group

HR Group

↓

AVG()

↓

One Result Per Group

---

# 🌍 Real World Examples

Amazon

↓

Orders by Category

↓

GROUP BY category

--------------------------

School

↓

Average Marks by Class

↓

GROUP BY class

--------------------------

Bank

↓

Transactions by Branch

↓

GROUP BY branch

--------------------------

Hospital

↓

Patients by Doctor

↓

GROUP BY doctor

--------------------------

E-Commerce

↓

Products by Brand

↓

GROUP BY brand

---

# ☕ Spring Boot Connection

Java

```java
@Query("""
SELECT e.department,
AVG(e.salary)
FROM Employee e
GROUP BY e.department
""")
List<Object[]> salaryReport();
```

Generated SQL

```sql
SELECT department,
AVG(salary)
FROM employee
GROUP BY department;
```

---

# 💡 Best Practices

✔ GROUP BY is usually used with Aggregate Functions.

✔ Group only meaningful columns.

✔ Keep SELECT and GROUP BY consistent.

---

# ⚠ Common Mistakes

❌ Wrong

```sql
SELECT name,
AVG(salary)
FROM employee
GROUP BY department;
```

Why?

Because name is neither:

- Aggregated
- Nor grouped

MySQL (with ONLY_FULL_GROUP_BY enabled) throws an error.

Correct

```sql
SELECT department,
AVG(salary)
FROM employee
GROUP BY department;
```

----------------------

❌ Forgetting Aggregate Functions.

Wrong

```sql
SELECT department
FROM employee
GROUP BY department;
```

Although valid, GROUP BY is most useful with aggregate functions.

---

# 🎯 Interview Questions

Q1. What is GROUP BY?

Q2. Why is GROUP BY used?

Q3. Can GROUP BY work without Aggregate Functions?

Q4. Difference between WHERE and GROUP BY?

Q5. Why do we use AVG(), SUM(), COUNT() with GROUP BY?

---

# 📌 Summary

GROUP BY

↓

Creates Groups

↓

Aggregate Functions

↓

One Result Per Group