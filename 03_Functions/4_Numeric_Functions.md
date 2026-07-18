# 📚 Lecture 4 - Numeric Functions

---

# 🎯 What are Numeric Functions?

Numeric Functions are built-in SQL functions that perform mathematical operations on numbers.

They help us:

- Round decimal values
- Find absolute values
- Calculate remainder
- Find powers and square roots
- Generate random numbers

---

# 🤔 Why Do We Need Numeric Functions?

Suppose an Employee table contains:

| Name | Salary |
|------|--------:|
| Vijay | 45325.75 |
| Rahul | 38750.40 |
| Aman | 52000.99 |

Questions:

- Round salary?
- Remove decimal?
- Calculate GST?
- Calculate bonus?
- Generate OTP?

Numeric Functions solve these problems.

---

# Functions Covered

✔ ROUND()

✔ CEIL()

✔ FLOOR()

✔ ABS()

✔ MOD()

✔ POWER()

✔ SQRT()

✔ RAND()

---

# 1. ROUND()

Rounds a decimal number.

Syntax

```sql
SELECT ROUND(123.5678);
```

Output

```
124
```

Round to 2 decimal places

```sql
SELECT ROUND(123.5678,2);
```

Output

```
123.57
```

---

# 2. CEIL()

Returns the next highest integer.

```sql
SELECT CEIL(45.2);
```

Output

```
46
```

---

# 3. FLOOR()

Returns the previous lowest integer.

```sql
SELECT FLOOR(45.9);
```

Output

```
45
```

---

# 4. ABS()

Returns the absolute (positive) value.

```sql
SELECT ABS(-500);
```

Output

```
500
```

---

# 5. MOD()

Returns the remainder after division.

```sql
SELECT MOD(25,4);
```

Output

```
1
```

Explanation

25 ÷ 4

Quotient = 6

Remainder = 1

---

# 6. POWER()

Raises a number to a power.

```sql
SELECT POWER(5,3);
```

Output

```
125
```

Meaning

5³ = 125

---

# 7. SQRT()

Returns square root.

```sql
SELECT SQRT(81);
```

Output

```
9
```

---

# 8. RAND()

Generates a random decimal number between 0 and 1.

```sql
SELECT RAND();
```

Example

```
0.452318
```

Random integer between 1 and 100

```sql
SELECT FLOOR(RAND()*100)+1;
```

---

# 🌍 Real Life Examples

Shopping Website

↓

Discount

↓

ROUND()

------------------------

GST

↓

ROUND(price * 1.18,2)

------------------------

Bank

↓

EMI Calculations

↓

POWER()

------------------------

Gaming App

↓

Random Rewards

↓

RAND()

------------------------

Attendance

↓

Days Left

↓

ABS()

---

# 🏗 Internal Working

Number

↓

Numeric Function

↓

Calculation Engine

↓

Returns New Number

---

# ☕ Spring Boot Connection

Java

```java
@Query("""
SELECT ROUND(AVG(e.salary),2)
FROM Employee e
""")
Double averageSalary();
```

Generated SQL

```sql
SELECT ROUND(AVG(salary),2)
FROM employee;
```

---

# 💡 Best Practices

✔ Use ROUND() for currency values.

✔ Use FLOOR() and CEIL() when decimals are not allowed.

✔ Use MOD() for even/odd logic.

✔ Use ABS() to remove negative signs.

---

# ⚠ Common Mistakes

❌ Using CEIL() instead of ROUND().

Example

45.1

ROUND()

↓

45

CEIL()

↓

46

Different outputs.

----------------------------

❌ Assuming RAND() always gives the same value.

It generates a new random number on each execution.

----------------------------

❌ Forgetting precision in currency calculations.

Use

ROUND(value,2)

for money.

---

# 🎯 Interview Questions

Q1. What is ROUND()?

Q2. Difference between CEIL() and FLOOR()?

Q3. What does ABS() return?

Q4. What is MOD() used for?

Q5. Difference between POWER() and SQRT()?

Q6. How do you generate a random number in SQL?

Q7. Why is ROUND(value,2) commonly used in finance?

---

# 📌 Summary

ROUND() → Round number

CEIL() → Next highest integer

FLOOR() → Previous lowest integer

ABS() → Positive value

MOD() → Remainder

POWER() → Exponent

SQRT() → Square root

RAND() → Random number