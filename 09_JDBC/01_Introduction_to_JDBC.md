# 📚 Lecture 1 - Introduction to JDBC

---

# 🎯 What is JDBC?

JDBC stands for

> Java Database Connectivity

It is a standard Java API that allows Java applications to communicate with relational databases.

Using JDBC, Java applications can

✔ Connect to Database

✔ Execute SQL Queries

✔ Retrieve Data

✔ Insert Data

✔ Update Data

✔ Delete Data

Simply,

JDBC acts as a bridge between Java and Database.

---

# Why JDBC?

Imagine

You have

Java Program

↓

MySQL Database

Java cannot directly understand

MySQL Protocol.

Similarly,

MySQL cannot understand

Java Objects.

JDBC acts as a Translator.

```
Java

↓

JDBC

↓

Database
```

---

# Real World Example

Suppose

Customer clicks

```
Login
```

Java creates SQL

```sql
SELECT *
FROM users
WHERE email='vijay@gmail.com';
```

JDBC

↓

Sends SQL to MySQL

↓

Database Executes Query

↓

Returns Result

↓

JDBC converts Result

↓

Java Objects

↓

Login Success

---

# Definition

JDBC is a Java API that provides methods and interfaces to communicate with relational databases.

Package

```java
java.sql
```

---

# What Can JDBC Do?

✔ Create Database Connection

✔ Execute SQL Queries

✔ Execute Stored Procedures

✔ Read Result

✔ Manage Transactions

✔ Handle Exceptions

✔ Close Resources

---

# JDBC Workflow

```
Java Program

↓

Load Driver

↓

Create Connection

↓

Create Statement

↓

Execute SQL

↓

Receive Result

↓

Close Resources
```

---

# JDBC Components

1.

DriverManager

↓

Creates Database Connection

---

2.

Connection

↓

Represents Connection with Database

---

3.

Statement

↓

Executes SQL

---

4.

PreparedStatement

↓

Parameterized SQL

Industry Standard

---

5.

CallableStatement

↓

Calls Stored Procedures

---

6.

ResultSet

↓

Stores SELECT Query Result

---

# Architecture

```
Java Application

↓

JDBC API

↓

DriverManager

↓

JDBC Driver

↓

MySQL Database
```

---

# Supported Databases

JDBC works with

✔ MySQL

✔ PostgreSQL

✔ Oracle

✔ SQL Server

✔ MariaDB

✔ SQLite

✔ H2

✔ DB2

---

# Example

Student Registration

↓

Java receives data

↓

JDBC connects to MySQL

↓

INSERT Query executes

↓

Student Saved

---

# Why Companies Use JDBC?

Because JDBC is

✔ Standard

✔ Portable

✔ Reliable

✔ Fast

✔ Supported by every database vendor

---

# JDBC vs File System

Without JDBC

```
Java

↓

Text File

```

Problems

❌ Slow

❌ No Security

❌ No Transactions

❌ Difficult Searching

---

With JDBC

```
Java

↓

Database

```

Advantages

✔ Fast

✔ Secure

✔ ACID Support

✔ Indexing

✔ Concurrency

---

# JDBC vs ODBC

| JDBC | ODBC |
|-------|------|
| Java Specific | Language Independent |
| Platform Independent | Driver Dependent |
| Better Performance | Slightly Slower |
| Used in Java | Used in Multiple Languages |

---

# JDBC vs Hibernate

| JDBC | Hibernate |
|-------|-----------|
| Manual SQL | Automatic SQL |
| Faster | Slightly Slower |
| More Code | Less Code |
| Low Level | High Level ORM |
| Learning Foundation | Enterprise Development |

---

# JDBC in Spring Boot

```
Spring Boot

↓

Spring Data JPA

↓

Hibernate

↓

JDBC

↓

MySQL
```

Even if you never write JDBC code,

Spring Boot still uses JDBC internally.

---

# Advantages

✔ Database Independent

✔ Platform Independent

✔ High Performance

✔ Secure

✔ Transaction Support

✔ Standard Java API

✔ Easy Integration

---

# Disadvantages

❌ Boilerplate Code

❌ Manual Resource Management

❌ Manual SQL Writing

❌ Learning Curve

---

# Best Practices

✔ Always use PreparedStatement.

✔ Always close Connection.

✔ Use try-with-resources.

✔ Never hardcode credentials.

✔ Use Connection Pooling.

---

# Common Mistakes

❌ Using Statement for user input.

❌ Forgetting to close resources.

❌ Ignoring SQL Exceptions.

❌ Creating a new Connection for every query.

---

# Interview Questions

Q1. What is JDBC?

A Java API used to communicate with relational databases.

---

Q2. Expand JDBC.

Java Database Connectivity.

---

Q3. Which package contains JDBC?

```java
java.sql
```

---

Q4. Name the major JDBC interfaces.

Connection

Statement

PreparedStatement

CallableStatement

ResultSet

---

Q5. Which JDBC object is used most in industry?

PreparedStatement.

---

Q6. Does Hibernate replace JDBC?

No.

Hibernate internally uses JDBC.

---

Q7. Can JDBC work with PostgreSQL?

Yes.

JDBC supports multiple relational databases.

---

# Visualization

```
              Java Application
                     │
                     ▼
                JDBC API
                     │
                     ▼
             JDBC Driver
                     │
                     ▼
              MySQL Database
                     │
                     ▲
               Query Result
```

---

# 📌 Summary

JDBC

↓

Java Database Connectivity

↓

Bridge Between Java & Database

↓

java.sql

↓

DriverManager

↓

Connection

↓

PreparedStatement

↓

ResultSet

↓

Foundation of Java Backend Development