# 📚 Lecture 3 - Database Types

---

# 🎯 What are Database Types?

Different applications have different requirements.

Because of this, multiple types of databases exist.

Every database stores data differently.

---

# 1. Relational Database (RDBMS)

A Relational Database stores data in the form of tables.

Data is organized into rows and columns.

Tables are connected using relationships.

Examples:

- MySQL
- PostgreSQL
- Oracle
- SQL Server

Example

Student Table

| id | name | age |
|----|------|-----|
|1|Vijay|21|

Order Table

| order_id | user_id |
|----------|---------|
|101|1|

---

# Advantages

- Easy to manage
- Supports SQL
- Data Integrity
- ACID Transactions
- Relationships

---

# 2. NoSQL Database

NoSQL means "Not Only SQL".

Data is not stored in tables.

It stores data as:

- Documents
- Key-Value
- Graph
- Column Family

Examples

- MongoDB
- Cassandra
- Redis
- Neo4j

Example

{
"name":"Vijay",
"age":21
}

---

# Advantages

- Flexible Structure
- High Performance
- Good for Big Data
- Horizontal Scaling

---

# RDBMS vs NoSQL

| RDBMS | NoSQL |
|--------|--------|
| Tables | Documents |
| SQL | JSON/Documents |
| Fixed Schema | Flexible Schema |
| Relationships | Embedded Data |
| ACID | BASE (many systems) |

---

# Which Database Will We Learn?

We will learn MySQL.

Because

- Industry Standard
- Java Backend
- Spring Boot
- Hibernate
- Interviews

---

# Spring Boot Connection

Spring Boot

↓

Hibernate

↓

MySQL

---

# Interview Questions

Q1. What is RDBMS?

Q2. Difference between SQL and NoSQL?

Q3. Give examples of SQL databases.

Q4. Give examples of NoSQL databases.

---

# Summary

- SQL databases use tables.
- NoSQL databases use documents or other flexible models.
- Java Backend developers should first master MySQL.