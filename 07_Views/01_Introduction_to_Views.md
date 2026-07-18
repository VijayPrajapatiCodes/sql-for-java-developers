# 📚 Lecture 1 - Introduction to Views

---

# 🎯 What is a View?

A View is a virtual table created from one or more tables.

It behaves like a normal table,

but it does not store the actual data.

Instead,

it stores the SQL query.

Whenever you access the View,

MySQL executes the stored query and returns the latest data.

---

# Real Life Example

Imagine a School ERP.

Database has

Student Table

Teacher Table

Marks Table

Attendance Table

Principal doesn't want all columns.

He only wants

Student Name

Roll Number

Percentage

Instead of writing the same query every day,

Create a View.

Now

Principal simply executes

```sql
SELECT * FROM student_report;
```

Done.

---

# Why Views?

Without View

```sql
SELECT
s.name,
s.roll_no,
m.percentage
FROM student s
JOIN marks m
ON s.id = m.student_id;
```

Every time

Same Query.

----------------------

With View

```sql
SELECT *
FROM student_report;
```

Easy.

Reusable.

---

# Is View a Real Table?

No.

Table

↓

Stores Data

View

↓

Stores SQL Query

---

# Visualization

Employee Table

```
ID

Name

Salary

Department
```

View

```
Employee Name

Department
```

View shows

Only required columns.

---

# Internal Working

Employee Table

↓

Data Stored

↓

View Query

↓

Latest Result

Every time you execute

```sql
SELECT *
FROM employee_view;
```

Database runs

Stored SQL

Again.

---

# Basic Syntax

```sql
CREATE VIEW employee_view AS

SELECT
id,
name,
department
FROM employee;
```

Now

```sql
SELECT *
FROM employee_view;
```

Works like a table.

---

# Example

Employee Table

|ID|Name|Department|Salary|
|--|----|----------|------|
|1|Vijay|IT|60000|
|2|Rahul|HR|45000|
|3|Neha|IT|70000|

View

```sql
CREATE VIEW employee_basic AS

SELECT
id,
name,
department
FROM employee;
```

Now

```sql
SELECT *
FROM employee_basic;
```

Output

|ID|Name|Department|
|--|----|----------|
|1|Vijay|IT|
|2|Rahul|HR|
|3|Neha|IT|

Salary hidden.

---

# Why Use Views?

✔ Simplify Complex Queries

✔ Hide Sensitive Data

✔ Improve Reusability

✔ Better Security

✔ Cleaner Code

✔ Reporting

---

# Multiple Tables

Views can be created using multiple tables.

Example

```sql
SELECT
e.name,
d.department_name

FROM employee e

JOIN department d

ON e.department_id = d.id;
```

Store this query

↓

View

↓

Reuse Anytime.

---

# Spring Boot Example

Repository

```java
@Entity

@Table(name="employee_view")

public class EmployeeView{

@Id

private Long id;

private String name;

private String department;

}
```

Now Spring Boot can fetch data directly from the View just like a table.

---

# Real World Examples

Amazon

Product Listing View

----------------------

Bank

Customer Summary View

----------------------

Hospital

Patient Report View

----------------------

College ERP

Student Result View

----------------------

Instagram

Public Profile View

---

# Advantages

✔ Easy to Use

✔ Reusable

✔ Secure

✔ Cleaner SQL

✔ Centralized Business Logic

---

# Disadvantages

❌ Normal Views do not store data.

❌ Complex Views can become slow.

❌ Some Views are not updateable.

---

# Best Practices

✔ Use meaningful names.

✔ Hide sensitive columns.

✔ Keep View logic simple.

✔ Use Views for reporting.

---

# Common Mistakes

❌ Assuming Views store data.

❌ Creating extremely complex nested Views.

❌ Using Views everywhere instead of proper table design.

---

# Interview Questions

Q1. What is a View?

Q2. Does a View store data?

Answer

No.

It stores only the SQL query.

Q3. Can a View be queried like a table?

Yes.

Q4. Why use Views?

Security

Reusability

Simpler Queries

Reporting

Q5. Can a View be created from multiple tables?

Yes.

---

# Comparison

| Feature | Table | View |
|----------|-------|------|
| Stores Data | ✅ | ❌ |
| Stores Query | ❌ | ✅ |
| Can be Queried | ✅ | ✅ |
| Used for Reporting | Limited | Excellent |
| Security | Normal | Better |

---

# 📌 Summary

View

↓

Virtual Table

↓

Stores SQL Query

↓

Does Not Store Data

↓

Can Join Multiple Tables

↓

Simplifies Queries

↓

Improves Security

↓

Excellent for Reporting