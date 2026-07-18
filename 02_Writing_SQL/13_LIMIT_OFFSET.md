# 📚 Lecture 13 - LIMIT & OFFSET

---

# 🎯 What is LIMIT?

LIMIT is used to restrict the number of rows returned by a query.

Instead of returning all records, LIMIT returns only the required number of records.

---

# 🤔 Why Do We Need LIMIT?

Suppose your Product table contains

10,00,000 products.

If a user opens your website,

Should you send all 10,00,000 products?

❌ No.

Instead,

Send only the first 10 or 20 products.

That's where LIMIT is used.

---

# 📖 Syntax

```sql
SELECT *
FROM table_name
LIMIT number;
```

Example

```sql
SELECT *
FROM student
LIMIT 5;
```

Returns only the first 5 rows.

---

# 🌍 Real Life Example

Student Table

+----+--------+-----+
| id | name   | age |
+----+--------+-----+
| 1  | Vijay  | 21  |
| 2  | Rahul  | 22  |
| 3  | Aman   | 20  |
| 4  | Rohit  | 23  |
| 5  | Neha   | 21  |
| 6  | Priya  | 22  |
+----+--------+-----+

Query

```sql
SELECT *
FROM student
LIMIT 3;
```

Output

+----+--------+-----+
| 1  | Vijay  | 21  |
| 2  | Rahul  | 22  |
| 3  | Aman   | 20  |
+----+--------+-----+

---

# 🎯 What is OFFSET?

OFFSET tells MySQL how many rows to skip before returning data.

---

# 📖 Syntax

```sql
SELECT *
FROM table_name
LIMIT row_count OFFSET skip_count;
```

Example

```sql
SELECT *
FROM student
LIMIT 3 OFFSET 3;
```

Meaning

Skip first 3 rows

↓

Return next 3 rows

Output

+----+--------+-----+
| 4  | Rohit  | 23  |
| 5  | Neha   | 21  |
| 6  | Priya  | 22  |
+----+--------+-----+

---

# LIMIT + OFFSET

Page 1

```sql
SELECT *
FROM student
LIMIT 10 OFFSET 0;
```

Page 2

```sql
SELECT *
FROM student
LIMIT 10 OFFSET 10;
```

Page 3

```sql
SELECT *
FROM student
LIMIT 10 OFFSET 20;
```

This is called Pagination.

---

# 🌍 Real Life Examples

Amazon

20 Products per page

↓

LIMIT 20 OFFSET 0

Next Page

↓

LIMIT 20 OFFSET 20

----------------------------------

Instagram

10 Posts

↓

LIMIT 10 OFFSET 0

----------------------------------

YouTube

20 Videos

↓

LIMIT 20 OFFSET 0

---

# 🏗 Internal Working

Application

↓

SELECT Query

↓

ORDER BY

↓

LIMIT

↓

OFFSET

↓

Database Returns Required Rows

---

# ☕ Spring Boot Connection

Java

```java
Pageable pageable =
PageRequest.of(0,10);

Page<Student> page =
studentRepository.findAll(pageable);
```

Hibernate generates

```sql
SELECT *
FROM student
LIMIT 10 OFFSET 0;
```

Next Page

```java
PageRequest.of(1,10);
```

Generated SQL

```sql
LIMIT 10 OFFSET 10;
```

---

# 💡 Best Practices

✔ Always use ORDER BY with LIMIT.

✔ Never paginate without sorting.

✔ Use pagination for APIs.

✔ Keep page size reasonable (10–50 records).

---

# ⚠ Common Mistakes

❌ Using LIMIT without ORDER BY.

The returned rows may not always be in the same order.

--------------------------

❌ Returning all rows.

```sql
SELECT *
FROM student;
```

This is inefficient for very large tables.

--------------------------

❌ Large OFFSET values.

Very high OFFSET values can slow down queries on huge tables.

---

# 🎯 Interview Questions

Q1. What is LIMIT?

Q2. What is OFFSET?

Q3. Why should LIMIT be used with ORDER BY?

Q4. What is Pagination?

Q5. How does Spring Boot implement pagination?

---

# 📌 Summary

- LIMIT restricts the number of rows.
- OFFSET skips rows.
- LIMIT + OFFSET implement pagination.
- ORDER BY should be used with LIMIT.
- Pagination improves API performance.