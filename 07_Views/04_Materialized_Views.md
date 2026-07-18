    # 📚 Lecture 4 - Materialized Views

---

# 🎯 What is a Materialized View?

A Materialized View stores the result of a query physically inside the database.

Unlike a normal View,

it stores

Actual Data

instead of only the SQL query.

---

# Normal View

```
View

↓

Stores SQL

↓

Runs Query Every Time

↓

Latest Data
```

---

# Materialized View

```
Materialized View

↓

Stores Result

↓

No Need To Run Query Again

↓

Very Fast
```

---

# Real Life Example

Suppose

Employee Table

10 Million Rows

Manager Dashboard

Needs

Department Wise Salary Report

Every Minute.

Normal View

↓

Runs Aggregation Every Time

↓

Slow

Materialized View

↓

Result Already Stored

↓

Fast

---

# Visualization

Employee Table

↓

Run Query

↓

Store Result

↓

Materialized View

↓

User Reads Stored Result

---

# Example Query

```sql
SELECT

department,

AVG(salary)

FROM employee

GROUP BY department;
```

Normal View

↓

Computes Every Time

Materialized View

↓

Stores

```
IT       65000

HR       45000

Sales    55000
```

---

# Performance Comparison

| Feature | Normal View | Materialized View |
|----------|-------------|-------------------|
| Stores Query | ✅ | ❌ |
| Stores Data | ❌ | ✅ |
| Query Speed | Slower | Faster |
| Data Freshness | Always Latest | Depends on Refresh |
| Storage | Low | Higher |

---

# Why is Materialized View Faster?

Because

Aggregation

JOIN

Sorting

Filtering

Already Done.

Database simply returns stored rows.

---

# Data Refresh

Suppose

Employee Salary Changed.

Materialized View

Still contains

Old Data.

Needs Refresh.

---

# Refresh Types

## 1. Manual Refresh

Administrator refreshes when required.

```
Old Data

↓

Refresh

↓

Latest Data
```

---

## 2. Scheduled Refresh

Example

Every Night

↓

Refresh Materialized View

Good for reports.

---

## 3. On Commit Refresh

Supported in some databases.

Whenever base table changes,

Materialized View updates automatically.

**Note:** MySQL does not support this natively.

---

# MySQL Reality

MySQL

❌ No Native Materialized View

Developers simulate it using

✔ Summary Tables

✔ Scheduled Events

✔ Cron Jobs

✔ ETL Pipelines

Example

```
Employee Table

↓

Night Job

↓

Report Table

↓

Dashboard
```

The "Report Table" behaves like a materialized view.

---

# Simulating in MySQL

Create Report Table

```sql
CREATE TABLE department_report AS

SELECT

department,

AVG(salary) avg_salary

FROM employee

GROUP BY department;
```

Refresh Later

```sql
TRUNCATE TABLE department_report;

INSERT INTO department_report

SELECT

department,

AVG(salary)

FROM employee

GROUP BY department;
```

---

# Spring Boot Example

Night Scheduler

```java
@Scheduled(cron="0 0 2 * * *")
```

Calls

```
refreshDepartmentReport();
```

Method

↓

Deletes Old Summary

↓

Inserts Latest Summary

Dashboard reads

```
department_report
```

instead of expensive joins.

---

# Real World Examples

Amazon

Sales Dashboard

↓

Summary Table

-----------------------

Bank

Daily Transactions Report

↓

Materialized Data

-----------------------

Hospital

Monthly Patient Report

↓

Stored Report

-----------------------

ERP

Attendance Dashboard

↓

Precomputed Summary

-----------------------

Analytics

Revenue Dashboard

↓

Materialized Data

---

# Advantages

✔ Extremely Fast Reporting

✔ Less CPU Usage

✔ Less Disk Reads During Reporting

✔ Excellent for Dashboards

✔ Better User Experience

---

# Disadvantages

❌ Uses Storage

❌ Data Can Become Stale

❌ Needs Refresh Strategy

❌ Maintenance Required

---

# Best Practices

✔ Use for heavy reports.

✔ Refresh during low traffic.

✔ Do not use for frequently changing transactional data unless refresh strategy supports it.

✔ Monitor refresh duration.

---

# Common Mistakes

❌ Expecting real-time data without refresh.

❌ Refreshing too frequently.

❌ Using materialized views for OLTP CRUD operations.

❌ Forgetting refresh failures.

---

# Interview Questions

Q1. What is a Materialized View?

A View that stores query results physically.

---

Q2. Difference between View and Materialized View?

View

↓

Stores Query

Materialized View

↓

Stores Data

---

Q3. Which one is faster?

Materialized View.

---

Q4. Why?

Because expensive computation is already completed.

---

Q5. Does MySQL support Materialized Views?

No.

They are implemented manually using summary tables and scheduled refreshes.

---

Q6. What is Refresh?

Updating stored data with latest data from base tables.

---

Q7. When should Materialized Views be used?

Large reports

Analytics

Dashboards

Business Intelligence

---

# Architecture

```
Base Tables

↓

Aggregation

↓

Summary Table
(Materialized View Concept)

↓

Dashboard

↓

Users
```

---

# 📌 Summary

Materialized View

↓

Stores Data

↓

Very Fast

↓

Requires Refresh

↓

Excellent for Reporting

↓

MySQL

↓

Use Summary Tables + Scheduled Refresh

↓

Enterprise Ready