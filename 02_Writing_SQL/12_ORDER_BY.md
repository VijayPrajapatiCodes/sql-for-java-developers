# 📚 Lecture 12 - ORDER BY

---

# 🎯 What is ORDER BY?

ORDER BY is used to sort the records returned by a SELECT query.

By default, SQL sorts data in Ascending (ASC) order.

Sorting can be done on:

- Numbers
- Strings
- Dates

---

# 🤔 Why Do We Need ORDER BY?

Suppose the Student table contains

+----+--------+-----+
| id | name   | age |
+----+--------+-----+
| 3  | Aman   | 20  |
| 1  | Vijay  | 21  |
| 5  | Rohit  | 23  |
| 2  | Rahul  | 22  |
+----+--------+-----+

This order may not be useful.

We can sort the data.

---

# 📖 Syntax

```sql
SELECT column_name
FROM table_name
ORDER BY column_name;
```

Example

```sql
SELECT *
FROM student
ORDER BY age;
```

---

# ASC (Ascending Order)

ASC sorts values from smallest to largest.

Numbers

1 → 100

Text

A → Z

Dates

Oldest → Newest

Example

```sql
SELECT *
FROM student
ORDER BY age ASC;
```

Output

20

21

22

23

---

# DESC (Descending Order)

DESC sorts values from largest to smallest.

Numbers

100 → 1

Text

Z → A

Dates

Newest → Oldest

Example

```sql
SELECT *
FROM student
ORDER BY age DESC;
```

Output

23

22

21

20

---

# Sorting by Text

```sql
SELECT *
FROM student
ORDER BY name ASC;
```

Output

Aman

Rahul

Rohit

Vijay

---

# Sorting by Date

```sql
SELECT *
FROM employee
ORDER BY joining_date DESC;
```

Newest employees appear first.

---

# Multiple Column Sorting

Example

```sql
SELECT *
FROM employee
ORDER BY department ASC,
salary DESC;
```

Meaning

First sort by department.

If two employees belong to the same department,

then sort by salary in descending order.

---

# 🌍 Real Life Examples

Amazon

```sql
ORDER BY price ASC
```

Cheapest products first.

----------------------

LinkedIn

```sql
ORDER BY created_at DESC
```

Latest posts first.

----------------------

Employee Portal

```sql
ORDER BY salary DESC
```

Highest salary first.

---

# 🏗 Internal Working

Application

↓

SELECT Query

↓

ORDER BY

↓

MySQL Sorts Data

↓

Returns Sorted Result

---

# ☕ Spring Boot Connection

Java

```java
studentRepository.findAll(
Sort.by("age"));
```

Generated SQL

```sql
SELECT *
FROM student
ORDER BY age ASC;
```

Descending

```java
Sort.by(Direction.DESC, "salary")
```

Generated SQL

```sql
SELECT *
FROM employee
ORDER BY salary DESC;
```

---

# 💡 Best Practices

✔ Always use ORDER BY when result order matters.

✔ Sort only the required columns.

✔ Combine ORDER BY with LIMIT for Top-N queries.

✔ Add indexes on frequently sorted columns for better performance.

---

# ⚠ Common Mistakes

❌ Forgetting ASC/DESC meaning.

ASC → Small to Large

DESC → Large to Small

------------------------

❌ Assuming SQL always returns data in insertion order.

There is no guarantee unless ORDER BY is used.

------------------------

❌ Sorting unnecessary columns.

This may reduce performance on very large tables.

---

# 🎯 Interview Questions

Q1. What is ORDER BY?

Q2. Difference between ASC and DESC?

Q3. Can ORDER BY sort multiple columns?

Q4. Does SQL guarantee record order without ORDER BY?

Q5. Why is ORDER BY important in backend applications?

---

# 📌 Summary

- ORDER BY sorts query results.
- ASC sorts in ascending order.
- DESC sorts in descending order.
- Multiple columns can be sorted.
- Always use ORDER BY when order matters.