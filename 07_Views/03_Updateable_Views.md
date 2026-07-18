# 📚 Lecture 3 - Updateable Views

---

# 🎯 What is an Updateable View?

An Updateable View is a View through which data can be modified.

Instead of updating the table directly,

you update the View.

The database automatically updates the underlying table.

---

# Real Life Example

Employee Table

|ID|Name|Department|Salary|
|--|----|----------|------|
|1|Vijay|IT|60000|
|2|Rahul|HR|45000|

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
UPDATE employee_basic
SET department='Finance'
WHERE id=2;
```

Result

Employee Table also becomes

|ID|Name|Department|
|--|----|----------|
|2|Rahul|Finance|

Because View is updateable.

---

# How Does It Work?

```
Application

↓

Update View

↓

Database

↓

Employee Table

↓

Data Updated
```

The View does not store data.

The table is updated.

---

# Simple Updateable View

```sql
CREATE VIEW employee_view AS

SELECT

id,

name,

salary

FROM employee;
```

Allowed

```sql
UPDATE employee_view

SET salary=70000

WHERE id=1;
```

---

# INSERT Through View

```sql
INSERT INTO employee_view

(id,name,salary)

VALUES

(5,'Aman',50000);
```

Employee table receives the new row.

---

# DELETE Through View

```sql
DELETE

FROM employee_view

WHERE id=5;
```

Employee table row deleted.

---

# When is a View NOT Updateable?

Some Views become Read Only.

Example

```sql
CREATE VIEW employee_report AS

SELECT

department,

AVG(salary)

FROM employee

GROUP BY department;
```

Now

```sql
UPDATE employee_report
SET avg_salary=50000;
```

❌ Error

Reason

AVG() is calculated.

There is no actual row to update.

---

# Views with GROUP BY

```sql
GROUP BY
```

↓

Read Only

---

# Views with DISTINCT

```sql
SELECT DISTINCT department
FROM employee;
```

↓

Read Only

---

# Views with Aggregate Functions

```sql
COUNT()

SUM()

AVG()

MIN()

MAX()
```

↓

Read Only

---

# Views with UNION

```sql
UNION
```

↓

Usually Read Only

---

# Views with Multiple Tables

Example

```sql
CREATE VIEW employee_department AS

SELECT

e.id,

e.name,

d.department_name

FROM employee e

JOIN department d

ON e.department_id=d.id;
```

Updating such views is restricted and depends on the database and the type of update.

Do not assume every JOIN view is updateable.

---

# WITH CHECK OPTION

Very Important Interview Topic

Create View

```sql
CREATE VIEW it_employees AS

SELECT *

FROM employee

WHERE department='IT'

WITH CHECK OPTION;
```

Now

```sql
UPDATE it_employees

SET department='HR'

WHERE id=1;
```

❌ Error

Reason

Updated row would no longer satisfy

```
department='IT'
```

The CHECK OPTION prevents this.

---

# Without CHECK OPTION

Same View

```sql
CREATE VIEW it_employees AS

SELECT *

FROM employee

WHERE department='IT';
```

Now

```sql
UPDATE it_employees

SET department='HR'

WHERE id=1;
```

Allowed.

After update,

the row disappears from the View because it no longer matches the filter.

---

# Spring Boot Example

Entity

```java
@Entity

@Table(name="employee_view")

public class EmployeeView{

@Id

private Long id;

private String name;

private BigDecimal salary;

}
```

Repository

```java
employeeRepository.save(employee);
```

Works only if the underlying database view is updateable.

---

# Real World Examples

Bank

Customer Basic Details View

↓

Updateable

----------------------------

Hospital

Patient Contact View

↓

Updateable

----------------------------

ERP

Student Result View

↓

Read Only

(Aggregation)

----------------------------

Dashboard

Sales Summary View

↓

Read Only

---

# Advantages

✔ Easy Updates

✔ Better Security

✔ Simple API Layer

✔ Controlled Data Access

---

# Disadvantages

❌ Not every View is updateable.

❌ Aggregated Views are read only.

❌ Complex JOIN Views have limitations.

---

# Best Practices

✔ Use updateable views for simple CRUD operations.

✔ Use reporting views only for reading.

✔ Use WITH CHECK OPTION when filtering rows.

✔ Test update behavior before using in production.

---

# Common Mistakes

❌ Assuming every View supports UPDATE.

❌ Updating aggregated Views.

❌ Forgetting WITH CHECK OPTION.

❌ Using JOIN Views without understanding restrictions.

---

# Interview Questions

Q1. What is an Updateable View?

A View through which INSERT, UPDATE and DELETE can modify the underlying table.

---

Q2. Can every View be updated?

No.

---

Q3. Name some non-updateable Views.

- GROUP BY
- DISTINCT
- Aggregate Functions
- UNION
- Many complex JOIN Views

---

Q4. What is WITH CHECK OPTION?

It ensures that rows modified through the View continue to satisfy the View's WHERE condition.

---

Q5. Why is an aggregated View read only?

Because aggregated values do not correspond to individual rows.

---

Q6. Does updating a View update the table?

Yes, if the View is updateable.

---

# Comparison

| Feature | Updateable View | Read-Only View |
|----------|----------------|----------------|
| SELECT | ✅ | ✅ |
| INSERT | ✅ | ❌ |
| UPDATE | ✅ | ❌ |
| DELETE | ✅ | ❌ |
| GROUP BY | ❌ | ✅ |
| Aggregate Functions | ❌ | ✅ |

---

# 📌 Summary

Simple View

↓

Updateable

↓

INSERT

UPDATE

DELETE

↓

Underlying Table Updated

--------------------------------

GROUP BY

DISTINCT

UNION

Aggregate Functions

↓

Read Only

--------------------------------

WITH CHECK OPTION

↓

Prevents Invalid Updates

↓

Production Ready