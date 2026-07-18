# 📚 Lecture 1 - Introduction to JPA

---

# 🎯 What is JPA?

JPA stands for

```
Java Persistence API
```

JPA is a Java Specification that provides a standard way to store, retrieve, update and delete Java Objects in a relational database.

Simply,

```
Java Object

↓

Database Table

↓

Java Object
```

JPA performs this conversion automatically.

---

# Full Form

```
J

Java

P

Persistence

A

API
```

---

# What is Persistence?

Persistence means

```
Saving Data Permanently.
```

Example

```
Student Object

↓

Database

↓

Stored Permanently
```

When the application restarts,

the data is still available.

---

# Problem Before JPA

Suppose we want to save one Student.

Using JDBC

```
Create Connection

↓

Write SQL

↓

Prepare Statement

↓

Execute Query

↓

Close Connection
```

For every table,

we write SQL manually.

Problems

❌ Too much code

❌ Difficult Maintenance

❌ Repeated Boilerplate

❌ Error Prone

---

# Solution

Use

```
JPA
```

Instead of writing SQL,

simply write

```java
studentRepository.save(student);
```

Done.

JPA generates SQL automatically.

---

# Is JPA a Framework?

No.

JPA is

```
Specification
```

It only defines rules.

It does not contain implementation.

---

# Then Who Implements JPA?

Different frameworks implement JPA.

Popular implementations

```
Hibernate ⭐⭐⭐⭐⭐

EclipseLink

OpenJPA
```

Today

```
Hibernate

↓

Industry Standard
```

---

# JPA vs Hibernate

JPA

↓

Specification

Hibernate

↓

Implementation

Example

```
JPA

=

Car Design

Hibernate

=

Actual Car
```

---

# JPA Architecture

```
Java Application

↓

Spring Data JPA

↓

Hibernate

↓

JDBC

↓

Database
```

---

# Complete Request Flow

```
Controller

↓

Service

↓

Repository

↓

Hibernate

↓

JDBC

↓

MySQL
```

---

# Why JPA?

Without JPA

```java
Connection

PreparedStatement

ResultSet

SQL
```

With JPA

```java
studentRepository.save(student);
```

Much cleaner.

---

# Features of JPA

✔ Object Relational Mapping (ORM)

✔ Automatic SQL Generation

✔ CRUD Operations

✔ Relationships

✔ Transactions

✔ Caching

✔ Pagination

✔ JPQL

✔ Native Queries

---

# What is ORM?

ORM means

```
Object Relational Mapping
```

Mapping

```
Java Class

↓

Database Table

Java Object

↓

Table Row

Variable

↓

Column
```

Example

```java
class Student{

    int id;

    String name;

}
```

becomes

```
students

id

name
```

---

# Real World Example

Student Object

```java
Student s =
new Student();

s.setName("Vijay");
```

JPA converts it into

```sql
INSERT INTO students(name)
VALUES('Vijay');
```

Automatically.

No SQL written by us.

---

# Advantages

✔ Less Code

✔ Easy CRUD

✔ Automatic Mapping

✔ Database Independent

✔ Easier Maintenance

✔ Better Productivity

✔ Industry Standard

---

# Disadvantages

❌ Learning Curve

❌ Generated SQL may not always be optimal

❌ Complex queries may still require JPQL or Native SQL

---

# JPA vs JDBC

| JDBC | JPA |
|------|-----|
| Manual SQL | Automatic SQL |
| More Code | Less Code |
| Low Level | High Level |
| Manual Mapping | Automatic Mapping |
| Faster for very simple operations | More productive for most applications |
| Used internally by Hibernate | Uses JDBC internally |

---

# Does JPA Replace JDBC?

No.

Important Architecture

```
Spring Boot

↓

Spring Data JPA

↓

Hibernate

↓

JDBC

↓

Database
```

JPA internally uses JDBC.

JDBC never disappears.

---

# Where is JPA Used?

✔ Banking

✔ E-Commerce

✔ Hospital

✔ ERP

✔ HRMS

✔ CRM

✔ Inventory

✔ Social Media

---

# Best Practices

✔ Use Spring Data JPA.

✔ Use Hibernate.

✔ Keep Entities simple.

✔ Prefer Repository interfaces.

✔ Learn SQL even if using JPA.

---

# Common Mistakes

❌ Thinking JPA is a Database.

❌ Thinking JPA replaces SQL.

❌ Ignoring generated SQL.

❌ Learning JPA without understanding JDBC.

---

# Interview Questions

### Q1. What is JPA?

A Java specification for Object Relational Mapping (ORM) and database persistence.

---

### Q2. Is JPA a Framework?

No.

It is a specification.

---

### Q3. Who implements JPA?

Hibernate, EclipseLink and OpenJPA.

---

### Q4. What is ORM?

Object Relational Mapping.

It maps Java Objects to Database Tables.

---

### Q5. Does JPA replace JDBC?

No.

JPA internally uses Hibernate,

and Hibernate internally uses JDBC.

---

### Q6. Which JPA implementation is most popular?

Hibernate.

---

# Visualization

```
Java Object

↓

Spring Data JPA

↓

Hibernate

↓

JDBC

↓

MySQL
```

---

# 📌 Summary

JPA

↓

Java Persistence API

↓

Specification

↓

Hibernate Implements It

↓

Uses JDBC Internally

↓

Automatic SQL

↓

ORM

↓

Foundation of Spring Boot Database Layer