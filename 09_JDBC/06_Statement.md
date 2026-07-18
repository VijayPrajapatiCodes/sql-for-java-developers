  # 📚 Lecture 6 - Statement

---

# 🎯 What is Statement?

Statement is an interface in the `java.sql` package used to execute SQL statements against the database.

It is one of the simplest ways to send SQL queries from Java to a database.

Package

```java
java.sql.Statement
```

---

# Real Life Example

Imagine

You write a letter.

↓

Post Office delivers it.

↓

Receiver reads it.

Similarly,

```
Java Program

↓

Statement

↓

Database

↓

Result
```

Statement delivers SQL queries to the database.

---

# Why Statement?

Once a Connection is established,

Java needs an object to send SQL queries.

That object is

```
Statement
```

---

# Internal Working

```
Java Application

↓

Connection

↓

createStatement()

↓

Statement Object

↓

SQL Query

↓

Database

↓

Result
```

---

# Creating Statement

```java
Statement statement =
connection.createStatement();
```

This creates a Statement object.

---

# Statement Workflow

```
Connection

↓

createStatement()

↓

Statement

↓

Execute SQL

↓

Database

↓

Result
```

---

# Main Methods

There are three important methods.

---

## 1️⃣ executeQuery()

Used for

```
SELECT
```

queries.

Returns

```
ResultSet
```

Example

```java
ResultSet rs =
statement.executeQuery(
"SELECT * FROM students"
);
```

---

## 2️⃣ executeUpdate()

Used for

```
INSERT

UPDATE

DELETE

CREATE

ALTER

DROP
```

Returns

```
int
```

(Number of affected rows)

Example

```java
int rows =
statement.executeUpdate(
"UPDATE students SET age=22 WHERE id=1"
);
```

---

## 3️⃣ execute()

General-purpose method.

Can execute

✔ SELECT

✔ INSERT

✔ UPDATE

✔ DELETE

Returns

```
boolean
```

Example

```java
boolean result =
statement.execute(sql);
```

If

```
true
```

↓

ResultSet returned.

If

```
false
```

↓

Update Count returned.

---

# Complete Example

```java
Statement statement =
connection.createStatement();

ResultSet rs =
statement.executeQuery(
"SELECT * FROM students"
);

while(rs.next()){

    System.out.println(
        rs.getInt("id")
    );

}
```

---

# SQL Execution Flow

```
Java

↓

Statement

↓

Database

↓

Execute SQL

↓

ResultSet

↓

Java
```

---

# Advantages

✔ Easy to Use

✔ Good for Static Queries

✔ Simple API

---

# Disadvantages

❌ SQL Injection Vulnerable

❌ Poor Performance for Repeated Queries

❌ No Parameter Support

❌ Not Recommended for User Input

---

# SQL Injection Problem

Suppose

User enters

```
' OR '1'='1
```

Java creates

```sql
SELECT *
FROM users
WHERE username=''
OR
'1'='1'
```

Database returns

Every User.

This is called

```
SQL Injection
```

Huge Security Risk.

---

# Example

Wrong

```java
String sql =
"SELECT * FROM users WHERE username='"
+ username + "'";
```

Never do this.

---

# Why PreparedStatement Was Introduced?

Statement

↓

String Concatenation

↓

SQL Injection

↓

Security Risk

PreparedStatement

↓

Parameterized Query

↓

Safe

↓

Faster

↓

Industry Standard

---

# Statement vs PreparedStatement

| Statement | PreparedStatement |
|------------|-------------------|
| Static SQL | Parameterized SQL |
| SQL Injection Risk | Safe |
| Slower for repeated execution | Faster |
| No Precompilation | Precompiled |
| Rarely Used Today | Industry Standard |

---

# Best Practices

✔ Use Statement only for static SQL.

✔ Close Statement after use.

✔ Use try-with-resources.

✔ Use PreparedStatement for user input.

---

# Common Mistakes

❌ Using Statement for Login.

❌ String Concatenation.

❌ Forgetting to close Statement.

❌ Ignoring SQL Injection.

---

# Interview Questions

### Q1. What is Statement?

An interface used to execute SQL statements.

---

### Q2. Which package contains Statement?

```java
java.sql.Statement
```

---

### Q3. Which method executes SELECT?

```java
executeQuery()
```

---

### Q4. Which method executes INSERT, UPDATE, DELETE?

```java
executeUpdate()
```

---

### Q5. Which method can execute any SQL statement?

```java
execute()
```

---

### Q6. Why is Statement not preferred?

Because it is vulnerable to SQL Injection and doesn't support parameterized queries.

---

### Q7. When should Statement be used?

Only for static SQL queries where user input is not involved.

---

# Real World Example

Imagine

Admin wants to see all students.

SQL

```sql
SELECT * FROM students;
```

Since there is no user input,

Statement can be used.

But

Login Form

↓

User enters username

↓

Never use Statement.

Use PreparedStatement.

---

# Visualization

```
Java Application
        │
        ▼
   Connection
        │
        ▼
 createStatement()
        │
        ▼
    Statement
        │
        ▼
 Execute SQL Query
        │
        ▼
   MySQL Database
        │
        ▲
    ResultSet / Count
```

---

# 📌 Summary

Statement

↓

Interface

↓

Used to Execute SQL

↓

executeQuery()

↓

executeUpdate()

↓

execute()

↓

Static SQL

↓

SQL Injection Risk

↓

Rarely Used in Industry

↓

PreparedStatement is Preferred