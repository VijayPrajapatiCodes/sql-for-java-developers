# 📚 Lecture 6 - SQL Constraints

---

# 🎯 What are Constraints?

Constraints are rules applied to table columns.

These rules ensure that only valid and correct data is stored in the database.

Without constraints, anyone can insert invalid or duplicate data.

---

# 🤔 Why Do We Need Constraints?

Imagine an Employee table.

| id | name | email |
|----|------|--------|
|1|Vijay|vijay@gmail.com|
|1|Rahul|vijay@gmail.com|

Problems:

- Duplicate ID
- Duplicate Email

This should never happen.

Constraints prevent such problems.

---

# Types of Constraints

1. PRIMARY KEY
2. NOT NULL
3. UNIQUE
4. DEFAULT
5. CHECK
6. AUTO_INCREMENT

---

# 1. PRIMARY KEY

A PRIMARY KEY uniquely identifies every row.

Rules

- Unique
- Cannot be NULL
- One Primary Key per table

Example

```sql
id INT PRIMARY KEY
```

---

# 2. NOT NULL

NOT NULL means a value is mandatory.

Wrong

```text
Name = NULL
```

Correct

```text
Name = Vijay
```

Example

```sql
name VARCHAR(100) NOT NULL
```

---

# 3. UNIQUE

UNIQUE does not allow duplicate values.

Example

```sql
email VARCHAR(100) UNIQUE
```

Allowed

```
vijay@gmail.com
rahul@gmail.com
```

Not Allowed

```
vijay@gmail.com
vijay@gmail.com
```

---

# 4. DEFAULT

If no value is provided, the default value is used.

Example

```sql
status VARCHAR(20) DEFAULT 'ACTIVE'
```

If you don't insert status,

MySQL stores

ACTIVE

automatically.

---

# 5. CHECK

CHECK validates data before inserting.

Example

```sql
age INT CHECK(age >= 18)
```

Allowed

20

25

30

Not Allowed

10

15

17

---

# 6. AUTO_INCREMENT

AUTO_INCREMENT automatically generates the next number.

Example

```sql
id INT AUTO_INCREMENT PRIMARY KEY
```

Inserted Records

1

2

3

4

5

You don't need to enter IDs manually.

---

# 🌍 Real Life Example

Student Table

| Column | Constraint |
|---------|------------|
| id | PRIMARY KEY + AUTO_INCREMENT |
| name | NOT NULL |
| email | UNIQUE |
| status | DEFAULT |
| age | CHECK(age >= 18) |

---

# 🏗 Internal Working

Application

↓

Insert Data

↓

Database Checks Constraints

↓

Valid?

↓

YES → Data Stored

NO → Error Returned

---

# ☕ Spring Boot Mapping

| SQL | Spring Boot |
|------|-------------|
| PRIMARY KEY | @Id |
| AUTO_INCREMENT | @GeneratedValue |
| NOT NULL | @Column(nullable = false) |
| UNIQUE | @Column(unique = true) |
| DEFAULT | columnDefinition |
| CHECK | Validation / Database Check |

---

# 💡 Best Practices

- Every table should have a PRIMARY KEY.
- Use AUTO_INCREMENT for IDs.
- Use UNIQUE for email and username.
- Use NOT NULL for mandatory fields.
- Use CHECK for validations.
- Use DEFAULT for common values.

---

# ⚠ Common Mistakes

❌ No Primary Key

Difficult to identify rows.

----------------------

❌ Email without UNIQUE

Duplicate accounts become possible.

----------------------

❌ Name without NOT NULL

Blank records may be inserted.

----------------------

❌ Manual IDs instead of AUTO_INCREMENT

Can create duplicate IDs.

---

# 🎯 Interview Questions

Q1. What is a Constraint?

Q2. Difference between PRIMARY KEY and UNIQUE?

Q3. Can PRIMARY KEY contain NULL?

Q4. Why is AUTO_INCREMENT used?

Q5. Difference between NOT NULL and DEFAULT?

---

# 📌 Summary

- Constraints protect data integrity.
- PRIMARY KEY uniquely identifies rows.
- NOT NULL makes a field mandatory.
- UNIQUE prevents duplicates.
- DEFAULT provides a default value.
- CHECK validates data.
- AUTO_INCREMENT generates IDs automatically.