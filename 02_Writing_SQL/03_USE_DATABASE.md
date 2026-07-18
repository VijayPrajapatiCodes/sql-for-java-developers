# 📚 Lecture 3 - USE DATABASE

---

# 🎯 What is USE?

USE is used to select a database for performing SQL operations.

Before creating tables or inserting data, we must select a database.

---

# 📖 Syntax

```sql
USE database_name;
```

Example

```sql
USE sql_backend;
```

---

# 🧠 Explanation

USE

↓

Select Database

↓

All future SQL queries will execute inside this database.

---

# 🌍 Real Life Example

Suppose MySQL contains

college_db

library_db

hospital_db

sql_backend

If you execute

```sql
USE hospital_db;
```

Now all tables will be created inside hospital_db.

---

# 💻 Practical

```sql
USE sql_backend;
```

---

# 🏗 Internal Working

You

↓

USE sql_backend;

↓

MySQL Server

↓

Database Selected

↓

Ready for SQL Queries

---

# ⚠ Important Notes

If you don't select a database,

CREATE TABLE may produce an error.

Always select a database first.

---

# ☕ Spring Boot Connection

Spring Boot automatically selects the database through

spring.datasource.url

Example

jdbc:mysql://localhost:3306/sql_backend

Developers usually do not write USE inside Spring Boot.

---

# 🎯 Interview Questions

Q1. What is USE command?

Q2. Why is USE required?

Q3. Can we create a table without selecting a database?

---

# 📌 Summary

USE selects the active database where SQL queries will execute.