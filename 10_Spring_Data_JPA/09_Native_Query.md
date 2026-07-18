# 📚 Lecture 9 - Native Query

---

# 🎯 What is Native Query?

A Native Query means writing actual database SQL inside Spring Data JPA.

Unlike JPQL,

Native Query works directly with

```
Database Tables

↓

Columns

↓

Database Specific Features
```

---

# JPQL vs Native SQL

JPQL

```
SELECT s
FROM Student s
WHERE s.age > 18
```

Native SQL

```sql
SELECT *
FROM students
WHERE age > 18;
```

Notice

JPQL

```
Student

↓

Entity
```

Native SQL

```
students

↓

Database Table
```

---

# Why Native Query?

JPQL cannot support every database feature.

Sometimes we need

✔ Window Functions

✔ Common Table Expressions (CTE)

✔ JSON Queries

✔ Stored Procedures

✔ Vendor Specific Functions

✔ Database Optimizations

---

# Internal Working

```
Repository

↓

@Query

↓

Native SQL

↓

JDBC

↓

Database
```

Hibernate does not translate Native SQL into another SQL dialect. It sends the SQL to the database and maps the result back to your entity or projection.

---

# Writing Native Query

```java
@Query(
value="""
SELECT *
FROM students
""",
nativeQuery=true
)
List<Student> findStudents();
```

Important

```
nativeQuery=true
```

Without it,

Spring treats the query as

```
JPQL
```

---

# Find By Email

```java
@Query(
value="""
SELECT *
FROM students
WHERE email=:email
""",
nativeQuery=true
)
Student findByEmail(
@Param("email") String email
);
```

---

# Multiple Parameters

```java
@Query(
value="""
SELECT *
FROM students
WHERE age>:age
AND salary>:salary
""",
nativeQuery=true
)
List<Student> search(
int age,
double salary
);
```

---

# LIKE Query

```java
@Query(
value="""
SELECT *
FROM students
WHERE name
LIKE CONCAT('%',:name,'%')
""",
nativeQuery=true
)
List<Student> search(
String name
);
```

---

# LIMIT

```java
@Query(
value="""
SELECT *
FROM students
LIMIT 5
""",
nativeQuery=true
)
List<Student> topStudents();
```

---

# ORDER BY

```java
@Query(
value="""
SELECT *
FROM students
ORDER BY salary DESC
""",
nativeQuery=true
)
List<Student> salaryList();
```

---

# Aggregate Functions

```java
@Query(
value="""
SELECT COUNT(*)
FROM students
""",
nativeQuery=true
)
long totalStudents();
```

---

# GROUP BY

```java
@Query(
value="""
SELECT department,
COUNT(*)

FROM students

GROUP BY department
""",
nativeQuery=true
)
List<Object[]> report();
```

---

# HAVING

```java
@Query(
value="""
SELECT department,
COUNT(*)

FROM students

GROUP BY department

HAVING COUNT(*)>5
""",
nativeQuery=true
)
List<Object[]> report();
```

---

# JOIN

```java
@Query(
value="""
SELECT s.*

FROM students s

JOIN departments d

ON s.department_id=d.id

WHERE d.name=:name
""",
nativeQuery=true
)
List<Student> getStudents(
String name
);
```

Notice

Native SQL joins

```
Tables

Foreign Keys
```

NOT

Entities.

---

# UPDATE Query

```java
@Modifying
@Transactional
@Query(
value="""
UPDATE students

SET salary=:salary

WHERE id=:id
""",
nativeQuery=true
)
int updateSalary(
Long id,
double salary
);
```

---

# DELETE Query

```java
@Modifying
@Transactional
@Query(
value="""
DELETE

FROM students

WHERE id=:id
""",
nativeQuery=true
)
int deleteStudent(
Long id
);
```

---

# INSERT Query

```java
@Modifying
@Transactional
@Query(
value="""
INSERT INTO students

(name,email)

VALUES

(:name,:email)
""",
nativeQuery=true
)
int insertStudent(
String name,
String email
);
```

Although possible, Spring Data JPA usually recommends using

```
repository.save()
```

for inserting entities.

---

# Window Function ⭐⭐⭐⭐⭐

Suppose

Employee Salary Ranking.

```sql
SELECT

name,

salary,

ROW_NUMBER()

OVER(ORDER BY salary DESC)

AS ranking

FROM employees;
```

Result

```
Vijay

50000

1

Rahul

45000

2
```

JPQL

❌ Cannot express standard SQL window functions.

Native SQL

✔ Yes.

---

# RANK()

```sql
SELECT

RANK()

OVER(ORDER BY salary DESC)

FROM employees;
```

---

# DENSE_RANK()

```sql
SELECT

DENSE_RANK()

OVER(ORDER BY salary DESC)

FROM employees;
```

---

# Common Table Expression (CTE)

```sql
WITH high_salary AS (

SELECT *

FROM employees

WHERE salary>50000

)

SELECT *

FROM high_salary;
```

JPQL

❌ No standard support.

Native SQL

✔ Yes (if your database supports it).

---

# JSON Query (MySQL)

Suppose

```
address

↓

JSON Column
```

```sql
SELECT

JSON_EXTRACT(address,'$.city')

FROM students;
```

JPQL

❌ No.

Native SQL

✔ Yes.

---

# Database Functions

Example

```sql
SELECT

NOW()

FROM students;
```

```sql
CURDATE()

CURRENT_TIMESTAMP

DATEDIFF()

IFNULL()
```

These are vendor-specific.

---

# Stored Procedure

Spring also supports

```java
@Procedure
```

Example

```java
@Procedure("calculate_salary")
void calculateSalary();
```

This is generally preferred over calling a stored procedure through a native query.

---

# DTO Projection

Instead of Entity

Return DTO.

Example

```java
@Query(
value="""
SELECT

name,

email

FROM students
""",
nativeQuery=true
)
List<Object[]> data();
```

Or map directly to an interface projection or a DTO using appropriate mapping strategies.

---

# Pagination

```java
@Query(
value="""
SELECT *

FROM students
""",
nativeQuery=true
)
Page<Student>

findAll(Pageable pageable);
```

For complex native queries, Spring Data may require an explicit `countQuery` so it can calculate the total number of rows correctly.

---

# Native Query vs JPQL

| JPQL | Native SQL |
|------|------------|
| Entity Based | Table Based |
| Portable | Database Specific |
| Easy | Powerful |
| Limited Features | Full Database Features |
| Preferred for Most Business Queries | Preferred for Vendor-Specific SQL |

---

# When to Use Native SQL?

✔ Complex Reports

✔ Dashboard Queries

✔ Analytics

✔ Window Functions

✔ JSON Queries

✔ Stored Procedures

✔ Database Optimization

Avoid it for simple CRUD.

---

# Best Practices

✔ Prefer JPQL first.

✔ Use Native SQL only when required.

✔ Keep SQL readable.

✔ Use DTO projections for reports.

✔ Test queries on your target database.

---

# Common Mistakes

❌ Using table names in JPQL.

❌ Forgetting `nativeQuery = true`.

❌ Returning incorrect entity mappings.

❌ Database-dependent SQL without considering portability.

❌ Using Native SQL for simple CRUD operations.

---

# Interview Questions

### Q1. What is Native Query?

A query written using the database's SQL syntax instead of JPQL.

---

### Q2. Difference between JPQL and Native SQL?

JPQL works with entities.

Native SQL works with tables.

---

### Q3. Why use `nativeQuery=true`?

To tell Spring Data that the query is raw SQL, not JPQL.

---

### Q4. When should Native SQL be used?

When JPQL cannot express the required query or when database-specific features are needed.

---

### Q5. Can Native SQL use Window Functions?

Yes.

---

### Q6. Can Native SQL call Stored Procedures?

It can, but Spring Data JPA also provides dedicated support through `@Procedure`.

---

### Q7. Which is preferred?

```
Derived Query

↓

JPQL

↓

Native SQL
```

Use the simplest option that satisfies the requirement.

---

# Visualization

```
Repository

        │

        ▼

Native SQL

        │

        ▼

JDBC

        │

        ▼

MySQL / PostgreSQL / Oracle

        │

        ▼

Result Mapping

        │

        ▼

Entity / DTO
```

---

# 📌 Summary

Native SQL

↓

Database Tables

↓

Columns

↓

Window Functions

↓

CTE

↓

JSON

↓

Stored Procedures

↓

Database Specific Features

↓

Enterprise Reporting