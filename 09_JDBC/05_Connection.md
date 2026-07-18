# 📚 Lecture 5 - Connection

---

# 🎯 What is Connection?

Connection is an interface in the `java.sql` package that represents an active connection between a Java application and a database.

Think of it as a **communication channel**.

Without a Connection,

❌ Java cannot send SQL queries.

❌ Database cannot return results.

---

# Real Life Example

Imagine calling your friend.

```
You

↓

Phone Call

↓

Friend
```

The phone call is the communication channel.

Similarly,

```
Java Application

↓

Connection

↓

MySQL Database
```

Connection acts as the communication channel.

---

# Package

```java
java.sql.Connection
```

It is an **interface**, not a class.

The JDBC Driver provides its implementation.

---

# How Connection is Created?

```java
Connection con =
DriverManager.getConnection(
url,
username,
password
);
```

DriverManager

↓

Creates Connection

↓

Returns Connection Object

---

# Internal Working

```
Java

↓

DriverManager

↓

JDBC Driver

↓

Authentication

↓

Database

↓

Connection Created

↓

Connection Object Returned
```

---

# Connection Lifecycle

```
Open Connection

↓

Execute SQL

↓

Commit/Rollback

↓

Close Connection
```

Always close the connection after use.

---

# Basic Example

```java
import java.sql.Connection;
import java.sql.DriverManager;

public class Main {

    public static void main(String[] args) {

        String url = "jdbc:mysql://localhost:3306/studentdb";
        String username = "root";
        String password = "root";

        try (Connection connection =
                     DriverManager.getConnection(
                             url,
                             username,
                             password)) {

            System.out.println("Connected Successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
```

---

# Important Methods

## 1. close()

Closes the database connection.

```java
connection.close();
```

---

## 2. isClosed()

Checks whether the connection is closed.

```java
connection.isClosed();
```

Returns

```
true

or

false
```

---

## 3. setAutoCommit()

Enables or disables Auto Commit.

```java
connection.setAutoCommit(false);
```

---

## 4. getAutoCommit()

Checks Auto Commit status.

```java
connection.getAutoCommit();
```

---

## 5. commit()

Permanently saves changes.

```java
connection.commit();
```

---

## 6. rollback()

Undoes changes.

```java
connection.rollback();
```

---

## 7. createStatement()

Creates a Statement object.

```java
Statement stmt =
connection.createStatement();
```

---

## 8. prepareStatement()

Creates a PreparedStatement object.

```java
PreparedStatement ps =
connection.prepareStatement(sql);
```

This is the preferred way in industry.

---

# Auto Commit

By default,

```
Auto Commit = true
```

Meaning

Every SQL statement is automatically committed.

Example

```java
connection.setAutoCommit(false);
```

Now,

You control when changes are saved.

---

# Manual Transaction

```java
connection.setAutoCommit(false);

...

connection.commit();
```

If an error occurs

```java
connection.rollback();
```

---

# Try-With-Resources

Modern Java recommends

```java
try(Connection con =
DriverManager.getConnection(...)){

}
```

Advantages

✔ Automatically closes the connection.

✔ Prevents resource leaks.

✔ Cleaner code.

---

# Why Close Connection?

Suppose

1000 users connect.

If connections are never closed,

```
Open Connections

↓

Memory Usage

↓

Connection Limit Reached

↓

Application Crash
```

Always close resources.

---

# Connection Pooling

Creating a connection is expensive.

Instead of creating a new connection every time,

Enterprise applications reuse existing connections.

```
Application

↓

Connection Pool

↓

Database
```

Spring Boot uses **HikariCP** by default.

---

# Best Practices

✔ Use try-with-resources.

✔ Close connections.

✔ Disable Auto Commit for transactions.

✔ Use PreparedStatement.

✔ Use Connection Pooling.

---

# Common Mistakes

❌ Forgetting to close the connection.

❌ Creating a new connection for every query.

❌ Hardcoding credentials.

❌ Ignoring SQL exceptions.

❌ Using Statement for user input.

---

# Interview Questions

### Q1. What is Connection?

An interface that represents an active connection between Java and a database.

---

### Q2. Which package contains Connection?

```java
java.sql.Connection
```

---

### Q3. Who creates the Connection object?

DriverManager using the appropriate JDBC Driver.

---

### Q4. Why is Connection important?

Because all SQL operations require an active database connection.

---

### Q5. What is Auto Commit?

A mode where every SQL statement is committed automatically.

---

### Q6. Why should we close the Connection?

To release database and system resources and avoid connection leaks.

---

### Q7. What is Connection Pooling?

A technique that reuses existing database connections instead of creating new ones.

---

# Real World Example

ATM Transaction

```
ATM

↓

Open Connection

↓

Verify Account

↓

Withdraw Money

↓

Update Balance

↓

Commit

↓

Close Connection
```

---

# Visualization

```
          Java Application
                 │
                 ▼
          DriverManager
                 │
                 ▼
          Connection Object
                 │
       ┌─────────┼─────────┐
       ▼         ▼         ▼
 Statement  PreparedStatement
                        ▼
                    ResultSet
                 │
                 ▼
           MySQL Database
```

---

# 📌 Summary

Connection

↓

Interface

↓

Communication Channel

↓

Created by DriverManager

↓

Execute SQL

↓

Commit / Rollback

↓

Close Connection

↓

Foundation of JDBC