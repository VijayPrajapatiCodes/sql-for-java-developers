# 📚 Lecture 1 - CREATE DATABASE

---

# 🎯 What is CREATE DATABASE?

CREATE DATABASE is a DDL (Data Definition Language) command.

It is used to create a new database in MySQL.

---

# 📖 Syntax

```sql
CREATE DATABASE database_name;
```

Example

```sql
CREATE DATABASE college_db;
```

---

# 🧠 Explanation

CREATE

↓

Create a new object.

DATABASE

↓

The object is a database.

college_db

↓

The name of the database.

---

# 🌍 Real Life Example

Amazon

Amazon Database

↓

Users

Products

Orders

Payments

Reviews

Before creating tables,

a database must be created.

---

# 💻 Practical

```sql
CREATE DATABASE sql_backend;
```

After execution,

a new database named **sql_backend** will be created.

---

# ⚠ Rules

- Database names should be meaningful.
- Avoid spaces.
- Use lowercase letters.
- Use underscore (_) instead of spaces.

Correct

```text
college_db
student_management
employee_db
```

Wrong

```text
College Database
My Database
Student-DB
```

---

# ☕ Spring Boot Connection

Spring Boot application connects to a database.

Example

```
Spring Boot

↓

sql_backend

↓

Tables

↓

Data
```

---

# 🎯 Interview Questions

Q1. What is CREATE DATABASE?

Q2. Which SQL category does CREATE DATABASE belong to?

Q3. Can two databases have the same name?

---

# 📌 Summary

- CREATE DATABASE creates a new database.
- It belongs to DDL.
- Every project starts by creating a database.