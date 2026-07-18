# 📚 Lecture 6 - View Security

---

# 🎯 Why Security Matters?

Suppose Employee table

|ID|Name|Department|Salary|Password|
|--|----|----------|------|---------|
|1|Vijay|IT|60000|abc123|
|2|Rahul|HR|50000|xyz456|

Should every employee see

Salary?

Password?

No.

Only HR should.

---

# Solution

Use Views.

Instead of

```sql
SELECT *
FROM employee;
```

Create

```sql
CREATE VIEW employee_public AS

SELECT

id,

name,

department

FROM employee;
```

Now users can access

```
employee_public
```

Salary and Password remain hidden.

---

# Column Level Security

Employee Table

```
ID

Name

Department

Salary

Password
```

View

```
ID

Name

Department
```

Sensitive columns removed.

---

# Example

```sql
CREATE VIEW employee_basic AS

SELECT

id,

name,

department

FROM employee;
```

User

```sql
SELECT *

FROM employee_basic;
```

Cannot see

Salary

Password

---

# Row Level Security

Sometimes

Not all rows

Should be visible.

Example

HR Employees only.

```sql
CREATE VIEW hr_employees AS

SELECT *

FROM employee

WHERE department='HR';
```

Now users only see HR records.

---

# Department Wise Access

IT Manager

↓

Only IT Employees

HR Manager

↓

Only HR Employees

Finance Manager

↓

Only Finance Employees

Views make this simple.

---

# SQL SECURITY

MySQL supports

```sql
SQL SECURITY DEFINER
```

and

```sql
SQL SECURITY INVOKER
```

---

# SQL SECURITY DEFINER

Query runs

Using permissions

Of the View Creator.

Example

Admin creates View.

Normal employee can query the View

even if they do not have direct access to the base table.

---

# SQL SECURITY INVOKER

Query runs

Using permissions

Of the person executing it.

If the user lacks permission,

the query fails.

---

# Example

```sql
CREATE
SQL SECURITY DEFINER
VIEW employee_public AS

SELECT

id,

name,

department

FROM employee;
```

---

# Banking Example

Customer Table

```
Account Number

Balance

Password

PAN

Phone
```

Customer View

```
Account Number

Phone
```

Password hidden.

PAN hidden.

Balance hidden if required.

---

# Hospital Example

Patient Table

```
Name

Disease

Doctor Notes

Bill

Insurance
```

Reception View

```
Name

Doctor

Appointment

Bill
```

Doctor Notes hidden.

---

# College ERP

Student Table

```
Name

Email

Phone

Marks

Fees

Password
```

Student View

```
Name

Email

Phone
```

Fees hidden.

Password hidden.

---

# Spring Boot Example

Entity

```java
@Entity

@Table(name="employee_public")

public class EmployeePublic{

@Id

private Long id;

private String name;

private String department;

}
```

API

```java
@GetMapping("/employees")
```

Returns

Only safe data.

No accidental password exposure.

---

# Advantages

✔ Better Security

✔ Hide Sensitive Columns

✔ Restrict Rows

✔ Cleaner APIs

✔ Easy Permission Management

---

# Disadvantages

❌ Not a replacement for proper database permissions.

❌ Wrong View design can still expose sensitive data.

❌ Too many Views become difficult to maintain.

---

# Best Practices

✔ Never expose passwords.

✔ Never expose OTPs.

✔ Never expose payment tokens.

✔ Create different Views for different roles.

✔ Combine Views with database privileges.

---

# Common Mistakes

❌ Giving users direct table access.

❌ Using SELECT * inside public Views.

❌ Forgetting to remove confidential columns.

❌ Depending only on application code for security.

---

# Interview Questions

Q1. Why are Views used for security?

To hide sensitive columns and restrict data exposure.

---

Q2. What is Column Level Security?

Showing only required columns through a View.

---

Q3. What is Row Level Security?

Filtering rows using WHERE conditions.

---

Q4. Difference between DEFINER and INVOKER?

DEFINER

↓

Runs using View creator's privileges.

INVOKER

↓

Runs using current user's privileges.

---

Q5. Should passwords be included in Views?

Never.

---

# Comparison

| Feature | Table | Secure View |
|----------|-------|-------------|
| Password Visible | ✅ | ❌ |
| Salary Visible | ✅ | Optional |
| Restricted Rows | ❌ | ✅ |
| Public API Safe | ❌ | ✅ |
| Better Security | ❌ | ✅ |

---

# 📌 Summary

View

↓

Hide Columns

↓

Hide Rows

↓

Safer APIs

↓

Role Based Access

↓

Column Level Security

↓

Row Level Security

↓

SQL SECURITY

↓

DEFINER

↓

INVOKER

↓

Production Ready