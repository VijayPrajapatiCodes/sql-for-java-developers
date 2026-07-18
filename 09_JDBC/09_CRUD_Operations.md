# 📚 Lecture 9 - CRUD Operations using JDBC

---

# 🎯 What is CRUD?

CRUD stands for

```
C → Create

R → Read

U → Update

D → Delete
```

These are the four basic database operations.

Almost every Java Backend application performs CRUD operations.

---

# Real World Example

Student Management System

```
Add Student

↓

View Student

↓

Update Student

↓

Delete Student
```

This is CRUD.

---

# Student Table

```sql
CREATE TABLE students(

    id INT PRIMARY KEY AUTO_INCREMENT,

    name VARCHAR(100),

    age INT,

    email VARCHAR(100)

);
```

---

# CRUD Flow

```
Java

↓

Connection

↓

PreparedStatement

↓

MySQL

↓

ResultSet / Update Count
```

---

# CREATE (INSERT)

## SQL

```sql
INSERT INTO students(name,age,email)
VALUES(?,?,?)
```

## Java

```java
String sql =
"INSERT INTO students(name,age,email)
VALUES(?,?,?)";

PreparedStatement ps =
connection.prepareStatement(sql);

ps.setString(1,"Vijay");
ps.setInt(2,22);
ps.setString(3,"vijay@gmail.com");

int rows = ps.executeUpdate();

System.out.println(rows + " Row Inserted");
```

---

# READ (SELECT)

## SQL

```sql
SELECT *
FROM students;
```

## Java

```java
String sql =
"SELECT * FROM students";

PreparedStatement ps =
connection.prepareStatement(sql);

ResultSet rs =
ps.executeQuery();

while(rs.next()){

    System.out.println(

        rs.getInt("id")

        +" "

        +rs.getString("name")

    );

}
```

---

# UPDATE

## SQL

```sql
UPDATE students
SET age=?
WHERE id=?
```

## Java

```java
String sql =
"UPDATE students
SET age=?
WHERE id=?";

PreparedStatement ps =
connection.prepareStatement(sql);

ps.setInt(1,23);

ps.setInt(2,1);

int rows =
ps.executeUpdate();
```

---

# DELETE

## SQL

```sql
DELETE
FROM students
WHERE id=?
```

## Java

```java
String sql =
"DELETE FROM students
WHERE id=?";

PreparedStatement ps =
connection.prepareStatement(sql);

ps.setInt(1,1);

ps.executeUpdate();
```

---

# CRUD Lifecycle

```
User Request

↓

Java

↓

PreparedStatement

↓

Database

↓

Result

↓

Java

↓

User
```

---

# executeQuery()

Used for

```
SELECT
```

Returns

```
ResultSet
```

---

# executeUpdate()

Used for

```
INSERT

UPDATE

DELETE
```

Returns

```
Affected Rows
```

---

# Why PreparedStatement?

Statement

↓

Unsafe

↓

SQL Injection

PreparedStatement

↓

Safe

↓

Fast

↓

Industry Standard

---

# Example Project Flow

Student Registration

```
User

↓

Fill Form

↓

Java

↓

PreparedStatement

↓

INSERT

↓

Database

↓

Success Message
```

---

# CRUD in Banking

Deposit

↓

UPDATE balance

Withdraw

↓

UPDATE balance

Transfer

↓

UPDATE sender

↓

UPDATE receiver

View Balance

↓

SELECT

Close Account

↓

DELETE

---

# CRUD in E-Commerce

Register User

↓

INSERT

Login

↓

SELECT

Update Profile

↓

UPDATE

Delete Account

↓

DELETE

---

# Best Practices

✔ Use PreparedStatement.

✔ Close resources.

✔ Validate input.

✔ Handle SQLException.

✔ Use Transactions where required.

---

# Common Mistakes

❌ Using Statement.

❌ Forgetting commit() when Auto Commit is disabled.

❌ Ignoring exceptions.

❌ Not checking affected rows.

---

# Folder Structure

```
StudentManagement/

│

├── DBConnection.java

├── Student.java

├── StudentDAO.java

└── Main.java
```

---

# Industry DAO Pattern

```
Controller

↓

Service

↓

DAO

↓

JDBC

↓

Database
```

DAO = Data Access Object

Responsible only for database operations.

---

# Interview Questions

### Q1. What is CRUD?

Create, Read, Update and Delete.

---

### Q2. Which JDBC object is used for CRUD?

PreparedStatement.

---

### Q3. Which method executes INSERT?

```
executeUpdate()
```

---

### Q4. Which method executes SELECT?

```
executeQuery()
```

---

### Q5. Why use DAO?

To separate database logic from business logic.

---

### Q6. Why use PreparedStatement for CRUD?

Because it is secure, faster and prevents SQL Injection.

---

# Visualization

```
User
   │
   ▼
Java Application
   │
   ▼
PreparedStatement
   │
   ▼
MySQL Database
   │
   ▼
Result
   │
   ▼
User
```

---

# 📌 Summary

CRUD

↓

Create

↓

Read

↓

Update

↓

Delete

↓

PreparedStatement

↓

executeUpdate()

↓

executeQuery()

↓

Foundation of Java Backend