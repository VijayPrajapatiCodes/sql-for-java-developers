# 📚 Lecture 4 - SQL Introduction

---

# 🎯 What is SQL?

SQL stands for Structured Query Language.

It is the language used to communicate with relational databases.

---

# Why SQL?

Without SQL,

we cannot

- Store Data
- Read Data
- Update Data
- Delete Data

---

# SQL is used for

- Creating Database
- Creating Tables
- Inserting Data
- Retrieving Data
- Updating Data
- Deleting Data

---

# SQL Example

Create Database

CREATE DATABASE college_db;

Create Table

CREATE TABLE student(
id INT,
name VARCHAR(100)
);

Insert

INSERT INTO student
VALUES(1,'Vijay');

Read

SELECT * FROM student;

Update

UPDATE student
SET name='Rahul'
WHERE id=1;

Delete

DELETE FROM student
WHERE id=1;

---

# SQL Categories

DDL

- CREATE
- ALTER
- DROP
- TRUNCATE

DML

- INSERT
- UPDATE
- DELETE

DQL

- SELECT

DCL

- GRANT
- REVOKE

TCL

- COMMIT
- ROLLBACK
- SAVEPOINT

---

# Spring Boot Connection

Spring Boot

↓

Hibernate

↓

SQL

↓

Database

---

# Interview Questions

Q1. What is SQL?

Q2. Why is SQL important?

Q3. Name SQL Categories.

---

# Summary

SQL is the language used to communicate with relational databases.