# 📚 Lecture 4 - DriverManager

---

# 🎯 What is DriverManager?

DriverManager is a class in the `java.sql` package that manages JDBC Drivers and establishes connections with databases.

It acts as a bridge between your Java application and the appropriate JDBC Driver.

Package

```java
java.sql.DriverManager
```

---

# Real Life Example

Imagine a Railway Station.

You tell the booking counter

"I want to go to Delhi."

The booking counter checks

✔ Which train goes to Delhi?

✔ Which platform?

✔ Which timing?

Then it sends you to the correct train.

Similarly,

```
Java Application

↓

DriverManager

↓

Correct JDBC Driver

↓

Database
```

DriverManager is like the Booking Counter.

---

# Why DriverManager?

Without DriverManager,

Java would have to know

- Which Driver to use
- How to load the Driver
- How to connect

DriverManager handles all of this automatically.

---

# Internal Working

```
Java Application

↓

DriverManager

↓

Search Registered Drivers

↓

Find Matching Driver

↓

Create Connection

↓

Return Connection Object
```

---

# Workflow

Suppose

```java
Connection con =
DriverManager.getConnection(
url,
username,
password
);
```

Internally,

```
Read JDBC URL

↓

Find Compatible Driver

↓

Ask Driver to Connect

↓

Driver Creates Connection

↓

Connection Returned
```

---

# Driver Registration

Old JDBC (Before JDBC 4)

We manually loaded the Driver.

```java
Class.forName(
"com.mysql.cj.jdbc.Driver"
);
```

This registered the Driver with DriverManager.

---

# Modern JDBC (JDBC 4+)

No manual loading required.

Simply

```java
Connection con =
DriverManager.getConnection(
url,
user,
password
);
```

The Driver is automatically discovered if the JDBC Driver JAR is present in the application's classpath.

---

# getConnection()

Most Important Method

```java
Connection getConnection(
String url,
String username,
String password
)
```

Returns

```
Connection Object
```

---

# JDBC URL

Every database has its own URL format.

MySQL

```text
jdbc:mysql://localhost:3306/studentdb
```

Breakdown

```
jdbc

↓

Protocol

mysql

↓

Database

localhost

↓

Server

3306

↓

Port

studentdb

↓

Database Name
```

---

# PostgreSQL URL

```text
jdbc:postgresql://localhost:5432/studentdb
```

---

# Oracle URL

```text
jdbc:oracle:thin:@localhost:1521:xe
```

---

# SQL Server URL

```text
jdbc:sqlserver://localhost:1433;databaseName=studentdb
```

---

# Connection Process

```
DriverManager

↓

Reads URL

↓

Chooses Driver

↓

Authenticates User

↓

Creates Socket Connection

↓

Returns Connection Object
```

---

# Multiple Drivers

Suppose

Application contains

✔ MySQL Driver

✔ PostgreSQL Driver

DriverManager checks

```
URL

↓

jdbc:mysql

↓

Uses MySQL Driver
```

If

```
jdbc:postgresql

↓

Uses PostgreSQL Driver
```

---

# Example

```java
import java.sql.Connection;
import java.sql.DriverManager;

public class Main {

    public static void main(String[] args) {

        String url =
        "jdbc:mysql://localhost:3306/studentdb";

        String username = "root";

        String password = "root";

        try (Connection connection =
                 DriverManager.getConnection(
                         url,
                         username,
                         password)) {

            System.out.println(
            "Database Connected Successfully!"
            );

        } catch (Exception e) {

            e.printStackTrace();

        }

    }

}
```

---

# DriverManager vs Driver

| DriverManager | Driver |
|---------------|--------|
| Manages Drivers | Communicates with Database |
| Finds Correct Driver | Converts Java Requests |
| Creates Connection | Executes Protocol Communication |
| java.sql.DriverManager | Driver Implementation |

---

# Advantages

✔ Automatic Driver Selection

✔ Easy to Use

✔ Supports Multiple Databases

✔ Standard Java API

✔ Platform Independent

---

# Disadvantages

❌ Creates New Connection Every Time

❌ No Connection Reuse

❌ Not Efficient for High-Traffic Applications

For enterprise applications,

Connection Pooling is preferred.

---

# Best Practices

✔ Use try-with-resources.

✔ Store URL separately.

✔ Never hardcode passwords.

✔ Use Connection Pooling (HikariCP) in production.

✔ Use environment variables or configuration files for credentials.

---

# Common Mistakes

❌ Wrong JDBC URL

❌ Wrong Port Number

❌ Invalid Username/Password

❌ Missing JDBC Driver Dependency

❌ Forgetting to close Connection

---

# Interview Questions

### Q1. What is DriverManager?

A JDBC class that manages database drivers and creates database connections.

---

### Q2. Which package contains DriverManager?

```java
java.sql
```

---

### Q3. What does getConnection() return?

A `Connection` object.

---

### Q4. Does DriverManager communicate directly with the database?

No.

It communicates through the appropriate JDBC Driver.

---

### Q5. Is Class.forName() required today?

Usually No.

Modern JDBC drivers register themselves automatically.

---

### Q6. Can DriverManager manage multiple drivers?

Yes.

It selects the appropriate driver based on the JDBC URL.

---

### Q7. Why is DriverManager not ideal for enterprise applications?

Because it creates a new database connection each time.

Enterprise applications use connection pools like HikariCP to reuse connections efficiently.

---

# Visualization

```
                 Java Application
                        │
                        ▼
          DriverManager.getConnection()
                        │
                        ▼
             Searches Registered Drivers
                        │
                        ▼
               MySQL JDBC Driver
                        │
                        ▼
                 MySQL Database
                        │
                        ▲
                 Connection Object
```

---

# 📌 Summary

DriverManager

↓

Manages JDBC Drivers

↓

Reads JDBC URL

↓

Finds Correct Driver

↓

Creates Database Connection

↓

Returns Connection Object

↓

Foundation of JDBC Connectivity