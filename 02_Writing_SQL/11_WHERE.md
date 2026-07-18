# 📚 Lecture 11 - WHERE Clause

---

# 🎯 What is WHERE?

WHERE is used to filter records.

It returns only those rows that satisfy the given condition.

Without WHERE,

SELECT returns all records.

With WHERE,

only matching records are returned.

---

# 🤔 Why Do We Need WHERE?

Suppose your Student table contains

+----+--------+-----+-----------+
| id | name   | age | city      |
+----+--------+-----+-----------+
| 1  | Vijay  | 21  | Lucknow   |
| 2  | Rahul  | 22  | Delhi     |
| 3  | Aman   | 20  | Lucknow   |
| 4  | Rohit  | 23  | Kanpur    |
+----+--------+-----+-----------+

If you only want students from Lucknow,

you don't need all rows.

You use WHERE.

---

# 📖 Syntax

```sql
SELECT column_name
FROM table_name
WHERE condition;
```

Example

```sql
SELECT *
FROM student
WHERE city = 'Lucknow';
```

---

# Comparison Operators

## Equal (=)

```sql
SELECT *
FROM student
WHERE age = 21;
```

Returns students whose age is exactly 21.

---

## Not Equal (!= or <>)

```sql
SELECT *
FROM student
WHERE age != 21;
```

Returns all students except age 21.

---

## Greater Than (>)

```sql
SELECT *
FROM student
WHERE age > 21;
```

---

## Less Than (<)

```sql
SELECT *
FROM student
WHERE age < 21;
```

---

## Greater Than or Equal (>=)

```sql
SELECT *
FROM student
WHERE age >= 21;
```

---

## Less Than or Equal (<=)

```sql
SELECT *
FROM student
WHERE age <= 21;
```

---

# AND Operator

All conditions must be true.

```sql
SELECT *
FROM student
WHERE city='Lucknow'
AND age>20;
```

Output

Only students

✔ from Lucknow

AND

✔ age greater than 20

---

# OR Operator

At least one condition must be true.

```sql
SELECT *
FROM student
WHERE city='Lucknow'
OR city='Delhi';
```

Returns students from either city.

---

# NOT Operator

Negates a condition.

```sql
SELECT *
FROM student
WHERE NOT city='Delhi';
```

Returns every student except Delhi.

---

# IN Operator

Used instead of multiple OR conditions.

Bad

```sql
WHERE city='Lucknow'
OR city='Delhi'
OR city='Kanpur'
```

Better

```sql
SELECT *
FROM student
WHERE city IN ('Lucknow','Delhi','Kanpur');
```

Cleaner and easier to read.

---

# BETWEEN

Used for ranges.

```sql
SELECT *
FROM student
WHERE age BETWEEN 20 AND 22;
```

Returns

20

21

22

---

# LIKE

Used for pattern matching.

Starts with V

```sql
SELECT *
FROM student
WHERE name LIKE 'V%';
```

Ends with y

```sql
SELECT *
FROM student
WHERE name LIKE '%y';
```

Contains "ij"

```sql
SELECT *
FROM student
WHERE name LIKE '%ij%';
```

---

# IS NULL

Returns rows having NULL values.

```sql
SELECT *
FROM student
WHERE email IS NULL;
```

---

# IS NOT NULL

```sql
SELECT *
FROM student
WHERE email IS NOT NULL;
```

---

# 🌍 Real Life Example

Login System

```sql
SELECT *
FROM users
WHERE email='vijay@gmail.com';
```

E-commerce

```sql
SELECT *
FROM products
WHERE price < 500;
```

Employee Management

```sql
SELECT *
FROM employee
WHERE department='IT';
```

---

# 🏗 Internal Working

Application

↓

WHERE Condition

↓

MySQL Optimizer

↓

Checks Every Row (or Index)

↓

Matching Records

↓

Result Returned

---

# ☕ Spring Boot Connection

Java

```java
studentRepository.findByName("Vijay");
```

Hibernate executes

```sql
SELECT *
FROM student
WHERE name='Vijay';
```

Another Example

```java
findByAgeGreaterThan(20);
```

Generated SQL

```sql
SELECT *
FROM student
WHERE age > 20;
```

---

# 💡 Best Practices

✔ Filter as much as possible using WHERE.

✔ Use IN instead of multiple OR conditions.

✔ Use BETWEEN for ranges.

✔ Use LIKE carefully on large tables because it can affect performance.

---

# ⚠ Common Mistakes

❌ Forgetting quotes for strings

Wrong

```sql
WHERE name = Vijay;
```

Correct

```sql
WHERE name = 'Vijay';
```

--------------------

❌ Using = with NULL

Wrong

```sql
WHERE email = NULL;
```

Correct

```sql
WHERE email IS NULL;
```

--------------------

❌ Writing too many OR conditions

Use IN instead.

---

# 🎯 Interview Questions

Q1. What is the WHERE clause?

Q2. Difference between WHERE and HAVING?

Q3. Difference between = and LIKE?

Q4. Difference between IN and OR?

Q5. Why can't we compare NULL using '='?

---

# 📌 Summary

- WHERE filters rows.
- = checks equality.
- >, <, >=, <= compare values.
- AND requires all conditions to be true.
- OR requires any one condition.
- IN simplifies multiple OR conditions.
- BETWEEN filters ranges.
- LIKE searches patterns.
- IS NULL checks NULL values.