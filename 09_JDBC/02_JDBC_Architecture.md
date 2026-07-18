# 📚 Lecture 2 - JDBC Architecture

---

# 🎯 What is JDBC Architecture?

JDBC Architecture defines the complete communication process between

✔ Java Application

and

✔ Relational Database.

It describes

How Java sends SQL

↓

How Database executes SQL

↓

How Result returns back to Java.

---

# Complete JDBC Flow

```

Java Application

↓

JDBC API

↓

DriverManager

↓

JDBC Driver

↓

Database

↓

JDBC Driver

↓

Java Application

```

Every SQL query follows this path.

---

# Real Life Example

Suppose

User clicks

```
Login
```

Java creates

```sql
SELECT *
FROM users
WHERE email='vijay@gmail.com';
```

This query travels

```

Java

↓

JDBC API

↓

DriverManager

↓

MySQL Driver

↓

MySQL Database

↓

Result

↓

Java

```

---

# Components of JDBC Architecture

There are five major components.

```
Application

↓

JDBC API

↓

DriverManager

↓

JDBC Driver

↓

Database
```

Let's understand each one.

---

# 1️⃣ Java Application

This is your Java program.

Example

```java
public class Main{

    public static void main(String[] args){

    }

}
```

Application creates SQL queries.

---

# 2️⃣ JDBC API

Package

```java
java.sql
```

Provides interfaces like

```
Connection

Statement

PreparedStatement

CallableStatement

ResultSet
```

JDBC API does not connect directly.

It only provides the standard interfaces.

---

# 3️⃣ DriverManager

DriverManager is responsible for

✔ Finding the correct JDBC Driver

✔ Creating Database Connection

Example

```java
Connection con =
DriverManager.getConnection(
url,
username,
password
);
```

Think of DriverManager as

Receptionist.

It connects Java to the correct driver.

---

# 4️⃣ JDBC Driver

Driver converts

Java Requests

↓

Database Language

and

Database Result

↓

Java Objects

Without Driver

Java cannot communicate with MySQL.

---

# Example

Java

```
connection.prepareStatement(sql);
```

Driver converts it into

Database protocol.

Database executes it.

Driver converts result back.

---

# 5️⃣ Database

Database executes SQL.

Example

```sql
SELECT *
FROM employee;
```

Returns

Rows

↓

Driver

↓

Java

---

# Complete Query Lifecycle

```
Java Code

↓

Connection Created

↓

Statement Created

↓

SQL Sent

↓

Database Executes

↓

ResultSet Returned

↓

Process Data

↓

Close Resources
```

---

# Visualization

```
+----------------------+
| Java Application     |
+----------+-----------+
           |
           v
+----------------------+
| JDBC API (java.sql)  |
+----------+-----------+
           |
           v
+----------------------+
| DriverManager        |
+----------+-----------+
           |
           v
+----------------------+
| MySQL JDBC Driver    |
+----------+-----------+
           |
           v
+----------------------+
| MySQL Database       |
+----------------------+
```

---

# 2-Tier Architecture

```
Java Application

↓

Database
```

Client directly communicates with Database.

Mostly used in

Desktop Applications.

Example

Student Management System.

---

# Visualization

```
Client

↓

Database
```

Simple

Fast

Less Secure.

---

# 3-Tier Architecture

Most modern applications use

3-Tier Architecture.

```
Client

↓

Spring Boot Server

↓

Database
```

Example

Amazon

Flipkart

Paytm

Netflix

---

# Visualization

```
Browser

↓

Spring Boot

↓

JDBC

↓

MySQL
```

---

# JDBC in Spring Boot

Even if you use

```
JpaRepository

Hibernate

Spring Data JPA
```

Internally

```
Spring Boot

↓

Hibernate

↓

JDBC

↓

MySQL
```

Everything finally reaches JDBC.

---

# Why JDBC API?

Suppose today

Database = MySQL

Tomorrow

Database = PostgreSQL

Your Java code changes very little because the JDBC API remains the same; you mainly change the JDBC driver and connection configuration.

This is called

Database Independence.

---

# Advantages

✔ Standard Java API

✔ Platform Independent

✔ Database Independent

✔ Secure

✔ Flexible

✔ Industry Standard

---

# Disadvantages

❌ Boilerplate Code

❌ Manual Resource Management

❌ Manual SQL Writing

---

# Best Practices

✔ Use PreparedStatement.

✔ Close all JDBC resources.

✔ Use try-with-resources.

✔ Use Connection Pooling.

✔ Never hardcode credentials.

---

# Common Mistakes

❌ Forgetting to close Connection.

❌ Using Statement for user input.

❌ Ignoring SQL Exceptions.

❌ Creating too many database connections.

---

# Interview Questions

Q1. What is JDBC Architecture?

It defines how Java communicates with a relational database.

---

Q2. Name the components of JDBC Architecture.

- Java Application
- JDBC API
- DriverManager
- JDBC Driver
- Database

---

Q3. What is the role of DriverManager?

It locates the appropriate JDBC driver and establishes a database connection.

---

Q4. Why do we need a JDBC Driver?

Because Java cannot directly communicate with the database protocol.

---

Q5. Difference between JDBC API and JDBC Driver?

JDBC API

↓

Standard Java interfaces.

JDBC Driver

↓

Database-specific implementation.

---

Q6. What is 2-Tier Architecture?

Client directly connects to Database.

---

Q7. What is 3-Tier Architecture?

Client

↓

Application Server

↓

Database.

---

Q8. Does Hibernate replace JDBC?

No.

Hibernate internally uses JDBC to communicate with the database.

---

# 📌 Summary

JDBC Architecture

↓

Java Application

↓

JDBC API

↓

DriverManager

↓

JDBC Driver

↓

Database

↓

ResultSet

↓

Java

↓

Foundation of Java Database Connectivity