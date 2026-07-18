# 📚 Lecture 5 - NULL Functions

---

# 🎯 What is NULL?

NULL means **no value** or **unknown value**.

It does NOT mean:

❌ 0

❌ Empty String (" ")

❌ False

It simply means

"There is no value stored."

---

# 🤔 Real Life Example

Employee Table

+----+--------+----------------------+----------+
| id | name   | email                | phone    |
+----+--------+----------------------+----------+
| 1  | Vijay  | vijay@gmail.com      | 98765432 |
| 2  | Rahul  | NULL                 | 98761234 |
| 3  | Aman   | aman@gmail.com       | NULL     |
| 4  | Neha   | NULL                 | NULL     |
+----+--------+----------------------+----------+

Notice

Rahul's email is unknown.

Neha's phone is unknown.

Unknown = NULL

---

# ❌ Biggest Beginner Mistake

Many students think

NULL = 0

Wrong

Example

Age = 0

means

Age is exactly zero.

Age = NULL

means

Age is unknown.

Huge Difference.

---

# Why NULL Exists?

Sometimes information is unavailable.

Examples

Customer hasn't entered phone number.

Employee hasn't uploaded Aadhaar.

Order hasn't been delivered yet.

Payment date is not available.

Database stores these unknown values as NULL.

---

# NULL Functions Covered

✔ IS NULL

✔ IS NOT NULL

✔ IFNULL()

✔ COALESCE()

✔ NULLIF()

---

# 1. IS NULL

Find rows where value is NULL.

Syntax

```sql
SELECT *
FROM employee
WHERE email IS NULL;
```

Output

Rahul

Neha

---

# 2. IS NOT NULL

Find rows having values.

```sql
SELECT *
FROM employee
WHERE email IS NOT NULL;
```

Output

Vijay

Aman

---

# Why Can't We Use '=' ?

Wrong

```sql
SELECT *
FROM employee
WHERE email = NULL;
```

Returns

Nothing.

Because

NULL is UNKNOWN.

Unknown can never be compared using =

Correct

```sql
WHERE email IS NULL
```

---

# 3. IFNULL()

Replaces NULL with another value.

Syntax

```sql
SELECT
name,
IFNULL(email,'Not Available')
FROM employee;
```

Output

Vijay

vijay@gmail.com

Rahul

Not Available

Neha

Not Available

---

# Why IFNULL?

Instead of showing

NULL

show

Not Available

or

0

or

Unknown

Useful for Reports.

---

# 4. COALESCE()

Returns the first non-NULL value.

Example

```sql
SELECT
COALESCE(phone,email,'No Contact')
FROM employee;
```

Meaning

Check Phone

↓

If NULL

↓

Check Email

↓

If NULL

↓

Show "No Contact"

---

Example

Phone

NULL

Email

aman@gmail.com

↓

Output

aman@gmail.com

---

Another Example

Phone

NULL

Email

NULL

↓

Output

No Contact

---

# Why COALESCE is Better than IFNULL?

IFNULL()

Checks only TWO values.

COALESCE()

Can check MANY values.

Example

```sql
COALESCE(phone,email,address,'Unknown')
```

Very common in enterprise projects.

---

# 5. NULLIF()

Returns NULL if two values are equal.

Syntax

```sql
SELECT NULLIF(100,100);
```

Output

NULL

Example

```sql
SELECT NULLIF(100,50);
```

Output

100

---

# Real Use

Avoid Divide by Zero

Without NULLIF

```sql
salary/0
```

Error.

Correct

```sql
salary/NULLIF(total_employee,0)
```

If total_employee = 0

↓

NULL

↓

No divide-by-zero error.

---

# 🌍 Real Life Examples

Hospital

Patient Phone Missing

↓

NULL

------------------------

Bank

Nominee Not Added

↓

NULL

------------------------

Shopping App

Coupon Not Applied

↓

NULL

------------------------

Netflix

Cancel Date

↓

NULL

Until user cancels.

---

# 🏗 Internal Working

Database

↓

Column

↓

NULL?

↓

Yes

↓

Return Replacement

↓

IFNULL()

or

COALESCE()

---

# ☕ Spring Boot Connection

Entity

```java
private String phone;
```

Database

```
NULL
```

Repository

```java
@Query("""
SELECT IFNULL(e.phone,'Not Available')
FROM Employee e
""")
List<String> phones();
```

Generated SQL

```sql
SELECT IFNULL(phone,'Not Available')
FROM employee;
```

---

# 💡 Best Practices

✔ Always check NULL using

IS NULL

IS NOT NULL

✔ Prefer COALESCE in enterprise applications.

✔ Handle NULL before displaying reports.

✔ Design nullable columns carefully.

---

# ⚠ Common Mistakes

❌ email = NULL

Wrong

✔ email IS NULL

------------------------

❌ COUNT(column)

Counts NULL values?

No.

COUNT(column)

Ignores NULL values.

COUNT(*)

Counts every row.

------------------------

❌ Forgetting NULL in calculations.

Example

100 + NULL

↓

NULL

---

# 🎯 Interview Questions

Q1. What is NULL?

Q2. Difference between NULL and 0?

Q3. Difference between NULL and Empty String?

Q4. Why can't we compare NULL using '='?

Q5. Difference between IFNULL() and COALESCE()?

Q6. What does NULLIF() do?

Q7. Difference between IS NULL and IS NOT NULL?

Q8. Difference between COUNT(*) and COUNT(column)?

---

# 📌 Summary

NULL

↓

Unknown Value

IS NULL

↓

Find Missing Values

IS NOT NULL

↓

Find Available Values

IFNULL()

↓

Replace NULL

COALESCE()

↓

First Non-NULL Value

NULLIF()

↓

Return NULL if Equal