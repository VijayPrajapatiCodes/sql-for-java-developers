# 📚 Lecture 5 - View vs Table vs Materialized View

---

# 🎯 What is a Table?

A Table is the main object in a database.

It physically stores data on disk.

Example

Employee Table

|ID|Name|Department|Salary|
|--|----|----------|------|
|1|Vijay|IT|60000|
|2|Rahul|HR|45000|

This data is actually stored inside the database.

---

# 🎯 What is a View?

A View is a virtual table.

It does NOT store actual data.

It only stores the SQL query.

Whenever you access the View,

the database executes the stored query and returns the latest result.

Example

```sql
CREATE VIEW employee_basic AS
SELECT id,name,department
FROM employee;
```

---

# 🎯 What is a Materialized View?

A Materialized View stores the result of a query physically.

Instead of executing the query every time,

it returns already stored results.

⚠ MySQL does not support native Materialized Views.

Developers simulate them using Summary Tables.

---

# Internal Working

## Table

```
Application

↓

Table

↓

Actual Stored Data
```

---

## View

```
Application

↓

View

↓

Stored SQL

↓

Base Table

↓

Latest Result
```

---

## Materialized View

```
Application

↓

Stored Result

↓

Fast Response
```

---

# Example

Employee Table

```text
ID   Name    Salary

1    Vijay   60000

2    Rahul   50000
```

View

```sql
SELECT
id,
name
FROM employee;
```

Output

```text
1 Vijay

2 Rahul
```

Materialized View

```text
ID Name AvgSalary

Already Stored
```

---

# Storage Comparison

Table

↓

Stores Data

View

↓

Stores Query Only

Materialized View

↓

Stores Query Result

---

# Performance Comparison

Table

Fast

↓

Simple Lookup

---------------------

View

Medium

↓

Runs Query Every Time

---------------------

Materialized View

Very Fast

↓

Reads Stored Result

---

# Data Freshness

Table

Always Latest

-----------------------

View

Always Latest

-----------------------

Materialized View

Depends on Refresh

---

# Security

Table

All Columns Visible

----------------------

View

Can Hide Columns

Example

Hide

Salary

Password

Bank Balance

----------------------

Materialized View

Same as View

---

# CRUD Support

| Feature | Table | View | Materialized View |
|----------|-------|------|-------------------|
| SELECT | ✅ | ✅ | ✅ |
| INSERT | ✅ | Some Views | Usually No |
| UPDATE | ✅ | Some Views | Usually No |
| DELETE | ✅ | Some Views | Usually No |

---

# Storage Cost

Table

High

Stores Data

-------------------

View

Very Low

Stores SQL Only

-------------------

Materialized View

High

Stores Result

---

# Performance Chart

```
Fastest Reporting

↓

Materialized View

↓

Table

↓

View (Complex Queries)
```

---

# Real World Example

## Amazon

Table

↓

Products

Orders

Customers

↓

View

↓

Public Product Listing

↓

Materialized View Concept

↓

Daily Sales Dashboard

---

## Banking

Table

↓

Transactions

↓

View

↓

Customer Statement

↓

Summary Table

↓

Monthly Reports

---

## Hospital

Table

↓

Patients

↓

View

↓

Doctor Dashboard

↓

Summary Table

↓

Hospital Analytics

---

# Spring Boot Example

Table

```java
@Entity
@Table(name="employee")
```

View

```java
@Entity
@Table(name="employee_basic")
```

Summary Table

```java
@Entity
@Table(name="department_report")
```

Spring Boot treats all of them like database tables.

The difference is in how the database stores and manages the data.

---

# Advantages

## Table

✔ Stores Data

✔ Full CRUD

✔ Base Database Object

---

## View

✔ Better Security

✔ Reusable Queries

✔ Cleaner SQL

✔ Reporting

---

## Materialized View

✔ Fast Reports

✔ Low CPU During Reporting

✔ Dashboard Friendly

---

# Disadvantages

## Table

❌ Exposes All Data

---

## View

❌ Runs Query Every Time

---

## Materialized View

❌ Needs Refresh

❌ Extra Storage

---

# Best Practices

✔ Use Tables for transactional data.

✔ Use Views to simplify complex queries.

✔ Use Summary Tables (Materialized View concept) for dashboards in MySQL.

✔ Never store business logic only inside Views.

---

# Common Mistakes

❌ Thinking View stores data.

❌ Using Materialized Views without refresh.

❌ Exposing sensitive columns through tables.

❌ Creating deeply nested Views.

---

# Interview Questions

Q1. Difference between Table and View?

Table stores data.

View stores SQL.

---

Q2. Difference between View and Materialized View?

View stores query.

Materialized View stores query result.

---

Q3. Which is faster?

Materialized View.

---

Q4. Which always shows latest data?

Table

View

---

Q5. Does MySQL support Materialized Views?

No.

Use Summary Tables instead.

---

# Complete Comparison

| Feature | Table | View | Materialized View |
|----------|-------|------|-------------------|
| Stores Data | ✅ | ❌ | ✅ |
| Stores SQL | ❌ | ✅ | ❌ |
| Stores Query Result | ❌ | ❌ | ✅ |
| Latest Data | ✅ | ✅ | Depends on Refresh |
| Query Speed | Fast | Medium | Very Fast |
| Storage Required | High | Very Low | High |
| CRUD Support | Full | Limited | Usually Read Only |
| Security | Normal | Better | Better |
| Reporting | Good | Better | Best |
| MySQL Support | ✅ | ✅ | ❌ (Use Summary Tables) |

---

# 📌 Summary

Table

↓

Stores Actual Data

↓

Best for CRUD

----------------------------

View

↓

Stores SQL Query

↓

Always Latest

↓

Better Security

----------------------------

Materialized View

↓

Stores Query Result

↓

Very Fast

↓

Needs Refresh

↓

MySQL

↓

Use Summary Tables