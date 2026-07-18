# 📚 Lecture 4 - Primary Key, @Id & @GeneratedValue

---

# 🎯 What is a Primary Key?

A Primary Key is a column that uniquely identifies every row in a table.

Properties

✔ Unique

✔ Cannot be NULL

✔ One Primary Key per table

✔ Used to identify records

Example

students

----------------------------

id | name | age

----------------------------

1 | Vijay | 22

2 | Rahul | 21

3 | Aman  | 20

----------------------------

Here

```
id
```

is the Primary Key.

---

# Why Primary Key?

Suppose

```
Students

↓

Vijay

↓

Vijay

↓

Vijay
```

How will database know which Vijay?

It cannot.

But

```
ID

101

102

103
```

Every record becomes unique.

---

# What is @Id?

`@Id` tells Hibernate

```
This field is the Primary Key.
```

Example

```java
@Id
private Long id;
```

Without

```
@Id
```

Hibernate throws

```
No identifier specified for entity
```

because every entity must have a primary key.

---

# Package

```java
import jakarta.persistence.Id;
```

---

# Internal Working

Application Starts

↓

Hibernate Scans Entity

↓

@Id Found

↓

Primary Key Mapping Created

↓

Entity Ready

---

# Example

```java
@Entity

public class Student{

    @Id

    private Long id;

}
```

Mapping

```
Java

↓

id

↓

Database

PRIMARY KEY
```

---

# Manual ID Generation

```java
Student s = new Student();

s.setId(100);

repository.save(s);
```

Problem

Developer must manually create IDs.

Risk

Duplicate IDs.

Human Error.

---

# Solution

Use

```
@GeneratedValue
```

---

# What is @GeneratedValue?

Hibernate automatically generates Primary Key values.

Example

```java
@Id

@GeneratedValue

private Long id;
```

Now

No need to write

```java
student.setId(...);
```

Hibernate handles it.

---

# Package

```java
import jakarta.persistence.GeneratedValue;
```

---

# Internal Working

New Entity

↓

ID = null

↓

Hibernate Generates ID

↓

INSERT

↓

Database Returns Generated ID

↓

Entity Updated

---

# Generation Strategies

```java
@GeneratedValue(strategy = ...)
```

There are

4 strategies.

---

# 1. AUTO ⭐⭐⭐

```java
@GeneratedValue(strategy=GenerationType.AUTO)
```

Hibernate chooses the best strategy for the current database.

```
Hibernate

↓

Chooses Automatically
```

Good for portability, but behavior depends on the database.

---

# 2. IDENTITY ⭐⭐⭐⭐⭐

```java
@GeneratedValue(strategy=GenerationType.IDENTITY)
```

Uses the database's auto-increment/identity feature.

Example

MySQL

```sql
AUTO_INCREMENT
```

Insert

```
1

2

3

4

5
```

Industry Standard for MySQL.

---

# 3. SEQUENCE ⭐⭐⭐⭐⭐

```java
@GeneratedValue(strategy=GenerationType.SEQUENCE)
```

Uses a database sequence.

Supported by

```
Oracle

PostgreSQL
```

Example

```
1001

1002

1003
```

Often performs better than IDENTITY on databases that support sequences.

---

# 4. TABLE ⭐⭐

```java
@GeneratedValue(strategy=GenerationType.TABLE)
```

Stores ID values inside a separate table.

Rarely used today because it is generally slower than sequences or identity columns.

---

# Comparison

| Strategy | MySQL | PostgreSQL | Oracle | Performance |
|-----------|--------|------------|---------|-------------|
| AUTO | Depends | Depends | Depends | Good |
| IDENTITY | ⭐ Best | Supported | Limited | Good |
| SEQUENCE | Not Native | ⭐ Best | ⭐ Best | Excellent |
| TABLE | Yes | Yes | Yes | Lowest |

---

# Complete Example

```java
@Entity

@Table(name="students")
public class Student{

    @Id

    @GeneratedValue(strategy=GenerationType.IDENTITY)

    private Long id;

    private String name;

}
```

Now

```java
Student s = new Student();

s.setName("Vijay");

repository.save(s);
```

Generated SQL

```sql
INSERT INTO students(name)
VALUES('Vijay');
```

Database

```
ID

↓

Automatically Generated
```

---

# UUID Primary Key ⭐⭐⭐⭐

Sometimes

Instead of numbers,

we use

```
550e8400-e29b-41d4-a716-446655440000
```

Advantages

✔ Globally Unique

✔ Good for distributed systems

✔ Hard to guess

Example (JPA 3.1+)

```java
@Id
@GeneratedValue(strategy = GenerationType.UUID)
private UUID id;
```

Or

```java
private UUID id;
```

---

# Natural Key vs Surrogate Key

Natural Key

```
Email

Aadhar

Passport Number
```

Comes from real-world data.

Problem

Can change.

---

Surrogate Key

```
ID

101

102

103
```

Artificial.

Never changes.

Industry Recommendation

```
Use Surrogate Key

(Long ID)

+

Unique Constraint

on Email
```

---

# Composite Primary Key

Sometimes

One column is not enough.

Example

```
student_id

course_id
```

Together become Primary Key.

JPA supports

```
@EmbeddedId

@IdClass
```

We'll study them separately.

---

# Best Practices

✔ Every Entity must have one Primary Key.

✔ Prefer Long over int.

✔ Use GenerationType.IDENTITY for MySQL.

✔ Use SEQUENCE for PostgreSQL and Oracle.

✔ Prefer Surrogate Keys.

✔ Add unique constraints for business fields.

---

# Common Mistakes

❌ No @Id.

❌ Manual ID generation.

❌ Using mutable business fields as primary keys.

❌ Using String IDs unnecessarily.

❌ Choosing the wrong generation strategy.

---

# Interview Questions

### Q1. What is a Primary Key?

A column that uniquely identifies each row in a table.

---

### Q2. What does @Id do?

Marks a field as the entity's primary key.

---

### Q3. What is @GeneratedValue?

It instructs Hibernate to generate primary key values automatically.

---

### Q4. Which strategy is commonly used with MySQL?

```
GenerationType.IDENTITY
```

---

### Q5. Which strategy is preferred for PostgreSQL?

```
GenerationType.SEQUENCE
```

---

### Q6. What is the difference between AUTO and IDENTITY?

AUTO lets Hibernate choose the strategy.

IDENTITY relies on the database's identity/auto-increment feature.

---

### Q7. Why are UUIDs used?

To generate globally unique IDs, especially in distributed systems.

---

### Q8. What is a Composite Primary Key?

A primary key made from two or more columns.

---

# Visualization

```
Student Entity

        │

      @Id

        │

@GeneratedValue

        │

Hibernate

        │

Database

        │

Generated ID

        │

Student Saved
```

---

# 📌 Summary

Primary Key

↓

@Id

↓

@GeneratedValue

↓

AUTO

↓

IDENTITY

↓

SEQUENCE

↓

TABLE

↓

UUID

↓

Foundation of Entity Identity