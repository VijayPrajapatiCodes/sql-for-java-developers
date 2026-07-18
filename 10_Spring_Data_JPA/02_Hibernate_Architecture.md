# 📚 Lecture 2 - Hibernate Architecture

---

# 🎯 What is Hibernate?

Hibernate is an **ORM (Object Relational Mapping) Framework** that implements the JPA Specification.

Hibernate automatically converts

```
Java Object

↓

Database Table

↓

Java Object
```

without writing SQL manually.

---

# Full Architecture

```
Client

↓

Controller

↓

Service

↓

Repository

↓

Spring Data JPA

↓

Hibernate

↓

JDBC

↓

Database
```

Hibernate works as a bridge between Java Objects and the database.

---

# Why Hibernate?

Suppose we have

```java
Student student = new Student();

student.setName("Vijay");
```

Without Hibernate

You write

```sql
INSERT INTO students(name)
VALUES('Vijay');
```

With Hibernate

```java
repository.save(student);
```

Hibernate automatically generates SQL.

---

# Hibernate Internal Architecture

```
Java Object

↓

EntityManager

↓

Hibernate Session

↓

Persistence Context

↓

JDBC

↓

Database
```

---

# Main Components

```
Configuration

↓

SessionFactory

↓

Session

↓

Transaction

↓

Database
```

Every Hibernate application follows this flow.

---

# 1. Configuration

Configuration loads

✔ application.properties

✔ Database URL

✔ Username

✔ Password

✔ Hibernate Settings

Example

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/studentdb

spring.datasource.username=root

spring.datasource.password=root
```

---

# 2. SessionFactory ⭐⭐⭐⭐⭐

SessionFactory creates Session objects.

Think of it as a

```
Connection Factory
```

Features

✔ Heavy Object

✔ Thread Safe

✔ One per Application

✔ Created only once

Visualization

```
Application Starts

↓

SessionFactory Created

↓

Used Entire Application
```

---

# 3. Session ⭐⭐⭐⭐⭐

Session is the heart of Hibernate.

It communicates with the database.

Responsible for

✔ Save

✔ Update

✔ Delete

✔ Read

✔ Dirty Checking

✔ Cache

Visualization

```
Session

↓

Save()

↓

Database
```

---

# Session Lifecycle

```
Open Session

↓

Perform Operations

↓

Commit

↓

Close Session
```

---

# Session Methods

Save Entity

```java
session.persist(student);
```

Find Entity

```java
session.find(Student.class,1L);
```

Remove Entity

```java
session.remove(student);
```

Merge Entity

```java
session.merge(student);
```

Flush

```java
session.flush();
```

---

# 4. Transaction

Every database modification should happen inside a transaction.

```
Session

↓

Begin Transaction

↓

Insert

↓

Update

↓

Delete

↓

Commit
```

Example

```java
transaction.commit();
```

Rollback

```java
transaction.rollback();
```

---

# 5. JDBC

Hibernate never directly talks to MySQL.

It always uses

```
Hibernate

↓

JDBC Driver

↓

MySQL
```

This is why JDBC knowledge is still important.

---

# 6. Database

Finally,

JDBC executes SQL on

```
MySQL

Oracle

PostgreSQL

SQL Server
```

---

# Complete Request Flow

```
Client

↓

Controller

↓

Service

↓

Repository

↓

Hibernate

↓

Session

↓

JDBC

↓

Database
```

---

# Persistence Context ⭐⭐⭐⭐⭐

Persistence Context is a memory area managed by Hibernate.

Whenever an Entity is loaded,

it is stored here.

```
Database

↓

Student

↓

Persistence Context

↓

Java Object
```

If the same entity is requested again within the same session,

Hibernate returns it from memory instead of querying the database.

---

# First Level Cache ⭐⭐⭐⭐⭐

Every Session has its own cache.

```
Database

↓

Session

↓

Cache

↓

Application
```

Example

```java
Student s1 = session.find(Student.class,1L);

Student s2 = session.find(Student.class,1L);
```

Database Hit

```
Only Once
```

Second call comes from cache.

---

# Second Level Cache

Shared across Sessions.

```
Session A

↓

Second Level Cache

↑

Session B
```

Useful for frequently accessed data.

Common providers

```
Ehcache

Caffeine

Infinispan
```

---

# Dirty Checking ⭐⭐⭐⭐⭐

One of Hibernate's most powerful features.

Suppose

```java
Student s = session.find(Student.class,1L);

s.setName("Rahul");
```

No

```java
UPDATE
```

is written by us.

Hibernate automatically detects the change.

At commit/flush time

↓

Generates UPDATE SQL.

---

# Flush vs Commit ⭐⭐⭐⭐⭐

Flush

```
Synchronizes memory with database.

SQL is generated and sent.

Transaction is still active.
```

Commit

```
Permanently saves transaction.

Cannot rollback after commit.
```

Visualization

```
Memory

↓

Flush

↓

Database

↓

Commit

↓

Permanent Save
```

---

# Entity States

Hibernate manages four entity states.

```
New (Transient)

↓

Managed (Persistent)

↓

Detached

↓

Removed
```

We'll study them in detail in the next lecture.

---

# Advantages

✔ Less Boilerplate

✔ Automatic SQL

✔ Dirty Checking

✔ Caching

✔ Transactions

✔ ORM

✔ High Productivity

---

# Disadvantages

❌ Learning Curve

❌ Hidden SQL

❌ Wrong mappings can reduce performance

---

# Hibernate vs JPA

| JPA | Hibernate |
|------|-----------|
| Specification | Framework |
| Defines Rules | Implements Rules |
| API | Implementation |
| Vendor Independent | Hibernate Specific |

---

# Best Practices

✔ Keep Session short.

✔ Use Spring-managed transactions.

✔ Don't create SessionFactory repeatedly.

✔ Understand generated SQL.

✔ Learn Fetch Strategies.

---

# Common Mistakes

❌ Creating SessionFactory multiple times.

❌ Long-running Sessions.

❌ Ignoring Lazy Loading.

❌ Not closing Sessions.

❌ Fetching unnecessary data.

---

# Interview Questions

### Q1. What is Hibernate?

An ORM framework that implements the JPA specification.

---

### Q2. What is SessionFactory?

A thread-safe factory that creates Session objects.

---

### Q3. What is Session?

The main Hibernate interface used to communicate with the database.

---

### Q4. What is Persistence Context?

A memory area where Hibernate manages entity objects during a Session.

---

### Q5. What is Dirty Checking?

Hibernate automatically detects changes made to managed entities and generates UPDATE statements during flush/commit.

---

### Q6. Difference between Flush and Commit?

Flush synchronizes SQL with the database.

Commit permanently saves the transaction.

---

### Q7. Does Hibernate use JDBC?

Yes.

Hibernate internally uses JDBC to communicate with the database.

---

# Visualization

```
          Spring Boot

               │

               ▼

        Spring Data JPA

               │

               ▼

          Hibernate

               │

        ┌──────┴──────┐
        ▼             ▼
  SessionFactory   Persistence Context
        │
        ▼
      Session
        │
        ▼
       JDBC
        │
        ▼
      MySQL
```

---

# 📌 Summary

Hibernate

↓

ORM Framework

↓

Implements JPA

↓

SessionFactory

↓

Session

↓

Persistence Context

↓

Dirty Checking

↓

First-Level Cache

↓

JDBC

↓

Database