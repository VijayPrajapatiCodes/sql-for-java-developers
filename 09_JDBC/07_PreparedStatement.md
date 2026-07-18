# 📚 Lecture 7 - PreparedStatement

---

# 🎯 What is PreparedStatement?

PreparedStatement is an interface in the `java.sql` package used to execute **parameterized SQL queries**.

It is an improved version of `Statement`.

Unlike `Statement`, it supports placeholders (`?`) and safely inserts user values into SQL.

Package

```java
java.sql.PreparedStatement
```

---

# Why PreparedStatement?

Suppose a Login Form.

User enters

```
Username

Password
```

If we create SQL like

```java
String sql =
"SELECT * FROM users WHERE username='" +
username +
"'";
```

This is dangerous.

A hacker can enter

```
' OR '1'='1
```

Database becomes

```sql
SELECT *
FROM users
WHERE username=''
OR
'1'='1'
```

Database returns every user.

This is called

```
SQL Injection
```

Huge Security Risk.

---

# Solution

Instead of concatenating Strings

Use

```sql
SELECT *
FROM users
WHERE username=?
```

Now Java replaces

```
?
```

with actual values safely.

---

# Real Life Example

Imagine

You have a Form.

Blank Spaces

```
Name : ______

Age : ______
```

Later

You fill values.

PreparedStatement works exactly like this.

SQL is prepared once.

Values are filled later.

---

# Syntax

```java
String sql =
"SELECT * FROM students WHERE id=?";

PreparedStatement ps =
connection.prepareStatement(sql);

ps.setInt(1,101);

ResultSet rs =
ps.executeQuery();
```

---

# Internal Working

```
Java

↓

PreparedStatement

↓

SQL Parsed

↓

Compiled

↓

Execution Plan Created

↓

Parameter Values Added

↓

Database Executes

↓

Result Returned
```

---

# Why Faster?

Statement

Every execution

↓

Parse

↓

Compile

↓

Execute

PreparedStatement

First Time

↓

Parse

↓

Compile

↓

Store Execution Plan

Later

↓

Only Replace Parameters

↓

Execute

Less Work

Better Performance

---

# Placeholders

```
?
```

Every

```
?
```

represents one parameter.

Example

```sql
SELECT *
FROM students
WHERE id=?
```

Two Parameters

```sql
SELECT *
FROM students
WHERE name=?
AND age=?
```

---

# Setting Parameters

String

```java
ps.setString(1,"Vijay");
```

Integer

```java
ps.setInt(2,22);
```

Double

```java
ps.setDouble(3,50000);
```

Boolean

```java
ps.setBoolean(4,true);
```

Date

```java
ps.setDate(5,date);
```

---

# CRUD Operations

## INSERT

```java
String sql =
"INSERT INTO students(name,age)
VALUES(?,?)";

PreparedStatement ps =
connection.prepareStatement(sql);

ps.setString(1,"Rahul");
ps.setInt(2,21);

ps.executeUpdate();
```

---

## UPDATE

```java
String sql =
"UPDATE students
SET age=?
WHERE id=?";
```

---

## DELETE

```java
String sql =
"DELETE
FROM students
WHERE id=?";
```

---

## SELECT

```java
String sql =
"SELECT *
FROM students
WHERE id=?";
```

---

# SQL Injection Prevention

Suppose

User enters

```
' OR '1'='1
```

PreparedStatement treats it as

```
Data

NOT SQL
```

Hence

No Injection.

---

# Statement vs PreparedStatement

| Statement | PreparedStatement |
|------------|-------------------|
| Static SQL | Parameterized SQL |
| SQL Injection Risk | Safe |
| Parses Every Time | Parsed Once |
| Slower | Faster |
| Rarely Used | Industry Standard |

---

# Real World Example

Login System

```
User

↓

Username

↓

PreparedStatement

↓

Database

↓

User Verified
```

Registration

↓

Insert User

↓

PreparedStatement

↓

Database

Banking

↓

Transfer Money

↓

PreparedStatement

↓

Database

Everything uses PreparedStatement.

---

# Best Practices

✔ Always use PreparedStatement.

✔ Never concatenate SQL Strings.

✔ Close PreparedStatement.

✔ Use try-with-resources.

✔ Validate User Input.

---

# Common Mistakes

❌ Using Statement for Login.

❌ Forgetting to set parameters.

❌ Wrong parameter index.

❌ Closing Connection before execution.

---

# Interview Questions

### Q1. What is PreparedStatement?

A JDBC interface used to execute parameterized SQL queries securely.

---

### Q2. Why is PreparedStatement better than Statement?

Because it prevents SQL Injection and improves performance through precompilation.

---

### Q3. What is SQL Injection?

A security vulnerability where malicious SQL is injected through user input.

---

### Q4. How does PreparedStatement prevent SQL Injection?

It sends SQL structure and parameter values separately, so user input is treated as data rather than executable SQL.

---

### Q5. What is Precompilation?

The database parses and compiles the SQL once, then reuses the execution plan for subsequent executions with different parameter values.

---

### Q6. Which methods are used to set values?

```
setString()

setInt()

setDouble()

setBoolean()

setDate()
```

---

### Q7. Can PreparedStatement execute all CRUD operations?

Yes.

It supports

SELECT

INSERT

UPDATE

DELETE

---

# Visualization

```
Java Application
        │
        ▼
PreparedStatement
        │
 SQL with ?
        │
        ▼
 Fill Parameters
        │
        ▼
 MySQL Database
        │
        ▲
 ResultSet / Update Count
```

---

# 📌 Summary

PreparedStatement

↓

Parameterized SQL

↓

Uses ?

↓

Precompiled

↓

Faster

↓

Prevents SQL Injection

↓

Supports CRUD

↓

Industry Standard

↓

Most Important JDBC Interface