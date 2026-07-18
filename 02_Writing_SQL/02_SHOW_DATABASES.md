# 📚 Lecture 2 - SHOW DATABASES

---

# 🎯 What is SHOW DATABASES?

SHOW DATABASES is used to display all databases available in the MySQL Server.

It is a metadata command because it displays information about databases.

---

# 📖 Syntax

```sql
SHOW DATABASES;
```

---

# 🧠 Explanation

SHOW

↓

Display

DATABASES

↓

All available databases

The semicolon (;) indicates the end of the SQL statement.

---

# 🌍 Real Life Example

Suppose your MySQL Server contains the following databases.

mysql

information_schema

performance_schema

sys

college_db

sql_backend

After executing

```sql
SHOW DATABASES;
```

Output

mysql

information_schema

performance_schema

sys

college_db

sql_backend

---

# 💻 Practical

```sql
SHOW DATABASES;
```

---

# 🏗 Internal Working

You

↓

SHOW DATABASES;

↓

MySQL Server

↓

Reads System Catalog

↓

Returns All Database Names

---

# ⚠ Important Notes

SHOW DATABASES only displays the names of databases.

It does not display tables.

---

# ☕ Spring Boot Connection

Normally Spring Boot connects to only one database.

Example

spring.datasource.url

↓

jdbc:mysql://localhost:3306/sql_backend

Spring Boot does not use SHOW DATABASES internally.

Developers mainly use it during development.

---

# 🎯 Interview Questions

Q1. What is SHOW DATABASES?

Q2. Does SHOW DATABASES display tables?

Q3. Is SHOW DATABASES a DDL command?

---

# 📌 Summary

SHOW DATABASES displays all databases available on the MySQL Server.