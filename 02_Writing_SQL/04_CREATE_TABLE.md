# 📚 Lecture 4 - CREATE TABLE

---

# 🎯 What is CREATE TABLE?

CREATE TABLE is a DDL (Data Definition Language) command.

It is used to create a new table inside a database.

A table stores related information in rows and columns.

---

# 🤔 Why Do We Need a Table?

A database is like a cupboard.

A table is like a drawer inside that cupboard.

Without a table, we cannot store any records.

Example

Database

↓

Student Table

↓

Student Records

---

# 📖 Syntax

```sql
CREATE TABLE table_name(
    column_name datatype,
    column_name datatype
);
```

Example

```sql
CREATE TABLE student(
    id INT,
    name VARCHAR(100),
    age INT
);
```

---

# 🧠 Understanding Line by Line

```sql
CREATE TABLE student(
```

CREATE TABLE

↓

Create a new table.

student

↓

Table Name.

---

```sql
id INT
```

id

↓

Column Name.

INT

↓

Integer Data Type.

Stores whole numbers.

Example

1

25

100

999

---

```sql
name VARCHAR(100)
```

VARCHAR

↓

Variable Character.

Stores text.

Maximum Length

100 Characters.

Examples

Vijay

Rahul

Aman

---

```sql
age INT
```

Stores age.

Example

18

20

25

---

# 🌍 Real Life Example

Student Table

| id | name | age |
|----|------|-----|
|1|Vijay|21|
|2|Rahul|22|
|3|Aman|20|

Every Row

↓

One Student

Every Column

↓

One Property

---

# 🏗 Internal Working

You

↓

CREATE TABLE

↓

MySQL Server

↓

Creates Table

↓

Stores Metadata

↓

Ready for Data

---

# ☕ Spring Boot Connection

Java

```java
@Entity
public class Student {

    private Integer id;

    private String name;

    private Integer age;

}
```

Database

↓

Student Table

| id | name | age |

Java Fields

↓

Database Columns

Java Object

↓

Database Row

---

# ⚠ Common Mistakes

❌ Forgetting commas

Wrong

```sql
CREATE TABLE student(
id INT
name VARCHAR(100)
);
```

Correct

```sql
CREATE TABLE student(
id INT,
name VARCHAR(100)
);
```

---

❌ Forgetting the semicolon

Every SQL statement should end with

;

---

❌ Using spaces in table names

Wrong

Student Table

Correct

student

student_table

student_details

---

# 💡 Best Practices

Use lowercase names.

Use meaningful table names.

Use underscore (_) instead of spaces.

Good Examples

student

employee

customer

order_details

Bad Examples

Table1

abc

Student Data

---

# 🎯 Interview Questions

Q1. What is CREATE TABLE?

Q2. Which SQL category does CREATE TABLE belong to?

Q3. What is the difference between a database and a table?

Q4. What is VARCHAR?

Q5. What is INT?

---

# 📌 Summary

- CREATE TABLE creates a new table.
- A table stores data in rows and columns.
- INT stores numbers.
- VARCHAR stores text.
- Java Class is similar to a Database Table.