# 📚 Lecture 8 - DESCRIBE TABLE (DESC)

---

# 🎯 What is DESCRIBE?

DESCRIBE (or DESC) is used to view the structure of a table.

It shows:

- Column Names
- Data Types
- NULL Allowed or Not
- Primary Key
- Default Values
- Extra Information (AUTO_INCREMENT)

DESCRIBE does not show the data stored in the table.

It only shows the table structure.

---

# 🤔 Why Do We Need DESCRIBE?

Suppose you created a table six months ago.

Now you forgot:

- Column names
- Data types
- Primary key
- Constraints

Instead of opening the CREATE TABLE query,

Simply execute

```sql
DESC student;
```

or

```sql
DESCRIBE student;
```

---

# 📖 Syntax

Using DESCRIBE

```sql
DESCRIBE table_name;
```

Using DESC

```sql
DESC table_name;
```

Both commands produce the same output.

---

# 🌍 Real Life Example

Student Table

```sql
CREATE TABLE student(

id INT AUTO_INCREMENT PRIMARY KEY,

name VARCHAR(100) NOT NULL,

email VARCHAR(100) UNIQUE,

age INT,

status VARCHAR(20) DEFAULT 'ACTIVE'

);
```

Execute

```sql
DESC student;
```

Output

```
+----------+--------------+------+-----+---------+----------------+
| Field    | Type         | Null | Key | Default | Extra          |
+----------+--------------+------+-----+---------+----------------+
| id       | int          | NO   | PRI | NULL    | auto_increment |
| name     | varchar(100) | NO   |     | NULL    |                |
| email    | varchar(100) | YES  | UNI | NULL    |                |
| age      | int          | YES  |     | NULL    |                |
| status   | varchar(20)  | YES  |     | ACTIVE  |                |
+----------+--------------+------+-----+---------+----------------+
```

---

# 🧠 Understanding Every Column

## Field

Column Name

Example

id

name

email

---

## Type

Data Type

Example

INT

VARCHAR

DATE

BOOLEAN

---

## Null

Can this column store NULL?

YES

↓

NULL Allowed

NO

↓

NOT NULL

---

## Key

Shows the type of key.

PRI

↓

Primary Key

UNI

↓

Unique Key

MUL

↓

Non-Unique Index (used in relationships)

---

## Default

Default value if no value is provided.

Example

ACTIVE

---

## Extra

Additional information.

Example

AUTO_INCREMENT

---

# 💻 Practical

```sql
USE sql_backend;

DESC student;
```

or

```sql
DESCRIBE student;
```

---

# 🏗 Internal Working

You

↓

DESC student

↓

MySQL Server

↓

Reads Metadata

↓

Returns Table Structure

---

# ☕ Spring Boot Connection

Suppose your Entity is

```java
@Entity
public class Student {

    @Id
    @GeneratedValue
    private Integer id;

    @Column(nullable = false)
    private String name;

    @Column(unique = true)
    private String email;
}
```

Hibernate creates the table.

You can verify it using

```sql
DESC student;
```

This helps confirm that the generated table matches your Entity.

---

# 💡 Best Practices

✔ Use DESC before writing INSERT statements.

✔ Verify column names before querying.

✔ Check data types before modifying a table.

✔ Verify constraints after Hibernate creates tables.

---

# ⚠ Common Mistakes

❌ Using DESC without selecting the database.

Correct

```sql
USE sql_backend;

DESC student;
```

-----------------------

❌ Confusing DESC with SELECT.

DESC

↓

Shows structure

SELECT

↓

Shows data

---

# 🎯 Interview Questions

Q1. What is DESCRIBE?

Q2. Difference between DESC and DESCRIBE?

Q3. Does DESCRIBE show table data?

Q4. What does PRI mean?

Q5. What does AUTO_INCREMENT appear under?

---

# 📌 Summary

- DESCRIBE shows the structure of a table.
- DESC is the short form of DESCRIBE.
- It displays columns, data types, keys, NULL information, default values and extra properties.
- It does not display records.