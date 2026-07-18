# 📚 Lecture 3 - Date Functions

---

# 🎯 What are Date Functions?

Date Functions are built-in SQL functions used to work with dates and time.

They help us:

- Get current date
- Get current time
- Get current date & time
- Extract year, month, day
- Calculate difference between dates
- Add or subtract days

---

# 🤔 Why Do We Need Date Functions?

Suppose an Orders table contains:

| id | order_date |
|----|------------|
|1|2026-07-15|
|2|2026-07-18|
|3|2026-07-20|

Questions:

- Today's orders?
- Orders older than 7 days?
- Orders placed this month?
- Customer age?

All these are solved using Date Functions.

---

# Functions Covered

✔ CURDATE()

✔ CURTIME()

✔ NOW()

✔ YEAR()

✔ MONTH()

✔ DAY()

✔ DATEDIFF()

✔ DATE_ADD()

✔ DATE_SUB()

---

# 1. CURDATE()

Returns today's date.

```sql
SELECT CURDATE();
```

Output

```
2026-07-18
```

---

# 2. CURTIME()

Returns current time.

```sql
SELECT CURTIME();
```

Output

```
10:45:30
```

---

# 3. NOW()

Returns current date and time.

```sql
SELECT NOW();
```

Output

```
2026-07-18 10:45:30
```

---

# 4. YEAR()

Extracts the year.

```sql
SELECT YEAR(order_date)
FROM orders;
```

Example

```
2026
```

---

# 5. MONTH()

Extracts the month.

```sql
SELECT MONTH(order_date)
FROM orders;
```

Output

```
7
```

---

# 6. DAY()

Extracts the day.

```sql
SELECT DAY(order_date)
FROM orders;
```

Output

```
18
```

---

# 7. DATEDIFF()

Calculates the difference between two dates.

```sql
SELECT DATEDIFF(CURDATE(),'2026-07-10');
```

Output

```
8
```

Meaning

Today's date - Given date = 8 days

---

# 8. DATE_ADD()

Adds days.

```sql
SELECT DATE_ADD(CURDATE(),
INTERVAL 10 DAY);
```

Output

```
2026-07-28
```

---

# 9. DATE_SUB()

Subtracts days.

```sql
SELECT DATE_SUB(CURDATE(),
INTERVAL 30 DAY);
```

Output

```
2026-06-18
```

---

# 🌍 Real Life Examples

Netflix

↓

Subscription Ends

↓

DATE_ADD()

-----------------------

Bank

↓

Last 30 Days Transactions

↓

DATE_SUB()

-----------------------

E-Commerce

↓

Today's Orders

↓

CURDATE()

-----------------------

Attendance System

↓

Current Time

↓

CURTIME()

---

# 🏗 Internal Working

Application

↓

Date Function

↓

MySQL Date Engine

↓

Returns Calculated Date

---

# ☕ Spring Boot Connection

Java

```java
@Query("""
SELECT o
FROM Order o
WHERE o.orderDate = CURRENT_DATE
""")
List<Order> todayOrders();
```

Generated SQL

```sql
SELECT *
FROM orders
WHERE order_date = CURDATE();
```

---

# 💡 Best Practices

✔ Store dates using DATE or DATETIME.

✔ Use NOW() for timestamps.

✔ Use CURDATE() when time is not required.

✔ Prefer database functions for date calculations.

---

# ⚠ Common Mistakes

❌ Storing dates in VARCHAR.

Correct

DATE

or

DATETIME

---------------------

❌ Using NOW() when only date is needed.

Use

CURDATE()

instead.

---------------------

❌ Ignoring time zones.

Applications with global users should handle time zones carefully.

---

# 🎯 Interview Questions

Q1. Difference between CURDATE() and NOW()?

Q2. What does CURTIME() return?

Q3. How do you extract the year from a date?

Q4. What is DATEDIFF()?

Q5. Difference between DATE_ADD() and DATE_SUB()?

---

# 📌 Summary

- CURDATE() → Current date
- CURTIME() → Current time
- NOW() → Current date & time
- YEAR() → Extract year
- MONTH() → Extract month
- DAY() → Extract day
- DATEDIFF() → Difference between dates
- DATE_ADD() → Add interval
- DATE_SUB() → Subtract interval