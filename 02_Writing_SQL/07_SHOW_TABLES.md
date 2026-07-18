# 📚 Lecture 7 - SHOW TABLES

---

# 🎯 What is SHOW TABLES?

SHOW TABLES is used to display all tables present in the currently selected database.

It does not display data inside the tables.

It only displays the names of the tables.

---

# 🤔 Why Do We Need SHOW TABLES?

Imagine you have created many tables.

Student

Employee

Product

Customer

Orders

Payments

Now you forget the table names.

Instead of guessing, simply execute

```sql
SHOW TABLES;
```

MySQL will display all table names.

---

# 📖 Syntax

```sql
SHOW TABLES;
```

---

# 🌍 Real Life Example

Database

sql_backend

Contains

student

employee

customer

product

orders

Run

```sql
SHOW TABLES;
```

Output

```
+----------------+
| Tables         |
+----------------+
| customer       |
| employee       |
| orders         |
| product        |
| student        |
+----------------+
```

---

# 💻 Practical

```sql
USE sql_backend;

SHOW TABLES;
```

---

# 🏗 Internal Working

You

↓

SHOW TABLES;

↓

MySQL Server

↓

Current Database

↓

Reads Metadata

↓

Returns Table Names

---

# ⚠ Important Notes

SHOW TABLES works only for the currently selected database.

If no database is selected,

MySQL may return an error.

Always execute

```sql
USE database_name;
```

before using SHOW TABLES.

---

# ☕ Spring Boot Connection

Spring Boot does not execute SHOW TABLES during normal application flow.

Developers use it while:

- Verifying tables
- Debugging
- Checking Hibernate table creation

If Hibernate creates tables automatically, SHOW TABLES helps verify that they were actually created.

---

# 💡 Best Practices

✔ Select the database first.

✔ Use meaningful table names.

✔ Verify tables after creating them.

---

# ⚠ Common Mistakes

❌ Forgetting to select the database.

Wrong

```sql
SHOW TABLES;
```

(if no database is selected)

Correct

```sql
USE sql_backend;

SHOW TABLES;
```

----------------------------

❌ Expecting table data.

SHOW TABLES only displays table names.

To view records, use

```sql
SELECT * FROM student;
```

---

# 🎯 Interview Questions

Q1. What is SHOW TABLES?

Q2. Does SHOW TABLES display records?

Q3. Why should we execute USE before SHOW TABLES?

Q4. Can SHOW TABLES display tables from every database?

---

# 📌 Summary

- SHOW TABLES displays all tables in the selected database.
- It shows only table names.
- It does not display records.
- Always select the database before using SHOW TABLES.