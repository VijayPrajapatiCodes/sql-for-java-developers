# 📚 Lecture 5 - SQL Data Types

---

# 🎯 What is a Data Type?

A Data Type defines what kind of data a column can store.

Every column must have a data type.

Example

Name

↓

Stores Text

Age

↓

Stores Numbers

Salary

↓

Stores Decimal Numbers

---

# Why are Data Types Important?

Data Types help the database:

- Store data correctly
- Save memory
- Improve performance
- Validate input

---

# Types of Data Types

1. Numeric Data Types

2. Character Data Types

3. Date and Time Data Types

4. Boolean Data Types

---

# 1. Numeric Data Types

## INT

Stores whole numbers.

Example

1

20

500

9999

Syntax

```sql
age INT
```

Java Mapping

```java
int

Integer
```

---

## BIGINT

Stores very large numbers.

Example

987654321012345

Java Mapping

```java
Long
```

---

## DECIMAL

Stores decimal values.

Mostly used for money.

Example

999.99

25000.75

Syntax

```sql
salary DECIMAL(10,2)
```

Java Mapping

```java
BigDecimal
```

---

# 2. Character Data Types

## CHAR

Fixed Length String.

Always reserves fixed space.

Example

Gender

YES

NO

Country Code

IN

US

UK

Syntax

```sql
country CHAR(2)
```

---

## VARCHAR

Variable Length String.

Most commonly used datatype.

Example

Name

City

Email

Address

Syntax

```sql
name VARCHAR(100)
```

Java Mapping

```java
String
```

---

## TEXT

Stores very large text.

Example

Blog

Description

Product Details

Comments

Syntax

```sql
description TEXT
```

---

# 3. Date and Time

## DATE

Stores only date.

Example

2026-07-18

Syntax

```sql
dob DATE
```

Java Mapping

```java
LocalDate
```

---

## TIME

Stores only time.

Example

10:30:00

Java Mapping

```java
LocalTime
```

---

## DATETIME

Stores date and time.

Example

2026-07-18 10:30:00

Java Mapping

```java
LocalDateTime
```

---

# 4. Boolean

Stores

TRUE

FALSE

Syntax

```sql
is_active BOOLEAN
```

Java Mapping

```java
boolean

Boolean
```

---

# 🌍 Real Life Example

Student Table

| Column | Data Type |
|---------|-----------|
| id | INT |
| name | VARCHAR(100) |
| age | INT |
| email | VARCHAR(100) |
| salary | DECIMAL(10,2) |
| dob | DATE |
| is_active | BOOLEAN |

---

# 🏗 Internal Working

Application

↓

Java Object

↓

Hibernate

↓

SQL Data Types

↓

Database Storage

---

# ☕ Spring Boot Mapping

| Java | SQL |
|------|-----|
| int | INT |
| long | BIGINT |
| String | VARCHAR |
| boolean | BOOLEAN |
| LocalDate | DATE |
| LocalDateTime | DATETIME |
| BigDecimal | DECIMAL |

---

# 💡 Best Practices

Use INT for IDs.

Use VARCHAR for names.

Use DECIMAL for money.

Use DATE for birth date.

Use DATETIME for timestamps.

Avoid using TEXT unless necessary.

---

# ⚠ Common Mistakes

❌ Store salary in VARCHAR.

Correct

DECIMAL

---------------------

❌ Store age in VARCHAR.

Correct

INT

---------------------

❌ Store date in VARCHAR.

Correct

DATE

---

# 🎯 Interview Questions

Q1. What is a Data Type?

Q2. Difference between CHAR and VARCHAR?

Q3. Difference between DATE and DATETIME?

Q4. Why is DECIMAL used for money?

Q5. Which datatype is used for boolean values?

---

# 📌 Summary

- INT stores whole numbers.
- VARCHAR stores text.
- CHAR stores fixed-length text.
- TEXT stores large text.
- DECIMAL stores money.
- DATE stores only date.
- DATETIME stores both date and time.
- BOOLEAN stores true or false.