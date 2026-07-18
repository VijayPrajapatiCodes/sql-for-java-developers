# 📚 Lecture 15 - Fetch Types (LAZY vs EAGER)

---

# 🎯 What is FetchType?

FetchType decides

```
WHEN

Hibernate

Loads

Related Objects
```

Example

```
Student

↓

Department
```

Question

When should Department be loaded?

Immediately?

OR

Only when needed?

This decision is called

```
FetchType
```

---

# Why FetchType?

Suppose

Student Table

```
10000 Records
```

Every Student has

```
Department

↓

University

↓

Address

↓

Country

↓

State

↓

City
```

Should Hibernate load

Everything

Every Time?

```
NO
```

Because

```
Huge Memory

+

Slow Query

+

Poor Performance
```

---

# Types of Fetch

There are only

```
Two
```

Types

```
1.

LAZY

2.

EAGER
```

---

# FetchType.LAZY ⭐⭐⭐⭐⭐

Meaning

```
Load

Only

When Required
```

Initially

Only

Main Entity

Loads.

---

# Example

```java
@ManyToOne(
fetch = FetchType.LAZY
)
private Department department;
```

---

# Internal Working

```
Student

↓

Loaded

Department

↓

Proxy Object

↓

Not Actual Data
```

Hibernate creates

```
Proxy
```

instead of

Real Object.

---

# Visualization

```
Database

↓

Student

↓

Hibernate

↓

Student Object

↓

Department Proxy

↓

Not Loaded
```

---

# What is Proxy?

Proxy is

```
Fake Object

↓

Placeholder

↓

Real Data

Not Loaded Yet
```

Example

```
Student

↓

Department Proxy

↓

department.getName()

↓

Database Query

↓

Real Department Loaded
```

---

# Example

```java
Student student =

repository.findById(1L)

.orElseThrow();
```

SQL

```sql
SELECT *

FROM students

WHERE id=1;
```

Department

Not Loaded.

Later

```java
student.getDepartment();
```

Now

SQL

```sql
SELECT *

FROM departments

WHERE id=1;
```

---

# FetchType.EAGER ⭐⭐⭐⭐⭐

Meaning

```
Load

Immediately
```

Whenever Student loads

Department

Also

Loads.

---

# Example

```java
@ManyToOne(
fetch=FetchType.EAGER
)
```

---

# SQL (Conceptually)

```sql
SELECT

Student

+

Department
```

Hibernate may use a JOIN or multiple SQL statements depending on the mapping and optimization strategy.

---

# Visualization

```
Student

↓

Loaded

↓

Department

↓

Loaded

Immediately
```

---

# LAZY vs EAGER

| LAZY | EAGER |
|------|--------|
| Loads On Demand | Loads Immediately |
| Faster Initial Query | More Data Loaded Initially |
| Better Performance in Many Cases | Can Load Unused Data |
| Uses Proxy | Loads Actual Entity |

---

# Default Fetch Types ⭐⭐⭐⭐⭐

| Relationship | Default Fetch |
|--------------|---------------|
| @OneToOne | EAGER |
| @ManyToOne | EAGER |
| @OneToMany | LAZY |
| @ManyToMany | LAZY |

⭐⭐⭐⭐⭐

Interview Favorite.

---

# Why Collection Uses LAZY?

Suppose

Department

↓

50000 Students

Should

50000

Load

Automatically?

```
No.
```

Hence

Collections

↓

LAZY.

---

# Why ManyToOne Uses EAGER?

JPA specification defines it this way.

However

In

Real Projects

Many Developers

Change It

To

```
LAZY
```

to improve performance.

---

# Hibernate Proxy

Suppose

```java
Student student =
repository.findById(1L)
.orElseThrow();
```

Department

Actually

Looks Like

```
Department$HibernateProxy
```

Until

```java
student.getDepartment();
```

Real Object

Loads.

---

# LazyInitializationException ⭐⭐⭐⭐⭐

Most Common Error.

Example

```java
Student student =
repository.findById(1L)
.orElseThrow();

return student;
```

Transaction

Ends.

Later

```java
student.getDepartment()
.getName();
```

Error

```
LazyInitializationException
```

Why?

Because

```
Session Closed

↓

Proxy

Cannot

Load Data
```

---

# Visualization

```
Transaction

Open

↓

Student Loaded

↓

Proxy

↓

Transaction Closed

↓

Access Proxy

↓

Exception
```

---

# How to Fix?

Option 1

Use

```
@Transactional
```

Keep transaction active while the lazy association is accessed.

---

Option 2 ⭐⭐⭐⭐⭐

Use

```
Fetch Join
```

Load

Everything

In

One Query.

---

Option 3

DTO Projection

Return only

Needed Data.

---

Option 4

Entity Graph

Specify

Exactly

What

Should Load.

---

Avoid solving the problem by simply changing everything to

```
EAGER
```

because that can create bigger performance issues.

---

# Open Session In View (OSIV)

Spring Boot can keep the Hibernate session open until the web view is rendered.

Flow

```
Controller

↓

Service

↓

Repository

↓

Session

Still Open

↓

Lazy Loads

Possible
```

Pros

✔ Convenient for simple applications.

Cons

❌ Hidden database queries during view rendering.

❌ Harder to control performance.

Many production teams disable OSIV and explicitly fetch the required data.

---

# N+1 Query Problem ⭐⭐⭐⭐⭐

Suppose

100 Students.

Query

```
SELECT *

FROM students;
```

Then

Every Student

Needs

Department.

Hibernate Executes

```
1 Query

↓

Students

+

100 Queries

↓

Departments

=

101 Queries
```

Called

```
N+1
```

---

# Solution 1

Fetch Join ⭐⭐⭐⭐⭐

```java
@Query("""

SELECT s

FROM Student s

JOIN FETCH s.department

""")
List<Student> findAllStudents();
```

Only

```
One Query
```

---

# Solution 2

@EntityGraph ⭐⭐⭐⭐⭐

```java
@EntityGraph(
attributePaths="department"
)
List<Student>

findAll();
```

Hibernate fetches the specified association eagerly for that query only.

---

# Solution 3

Batch Fetching

```properties
spring.jpa.properties.hibernate.default_batch_fetch_size=20
```

Instead of

```
100 Queries
```

Hibernate groups lazy loads into batches, reducing the number of SQL statements.

---

# DTO Projection ⭐⭐⭐⭐⭐

Instead of

Returning

Entity

Return

DTO.

```java
record StudentDto(

String name,

String department

){}
```

JPQL

```java
@Query("""

SELECT new

com.demo.StudentDto(

s.name,

d.name

)

FROM Student s

JOIN s.department d

""")
```

Only

Needed Data

Comes.

---

# Internal Working

```
Controller

↓

Service

↓

Repository

↓

Hibernate

↓

Fetch Strategy

↓

Database

↓

Entity / DTO
```

---

# Best Practices

✔ Prefer LAZY unless EAGER is truly required.

✔ Use Fetch Join for specific use cases.

✔ Use DTOs in REST APIs.

✔ Use Entity Graph for flexible fetch plans.

✔ Monitor generated SQL.

✔ Benchmark before optimizing.

---

# Common Mistakes

❌ Setting every relationship to EAGER.

❌ Returning entities directly from REST APIs.

❌ Ignoring N+1 Query issues.

❌ Accessing lazy proxies outside a transaction.

❌ Disabling LAZY without understanding the cost.

---

# Interview Questions

### Q1. What is FetchType?

It defines when related entities are loaded.

---

### Q2. Difference between LAZY and EAGER?

LAZY loads on demand.

EAGER loads immediately.

---

### Q3. What is a Hibernate Proxy?

A placeholder object used for lazy loading.

---

### Q4. What causes LazyInitializationException?

Accessing a lazy association after the persistence context/session has been closed.

---

### Q5. What is the default FetchType of @ManyToOne?

```
EAGER
```

---

### Q6. What is the default FetchType of @OneToMany?

```
LAZY
```

---

### Q7. What is N+1 Query Problem?

Loading parent entities and then triggering additional queries for each associated entity.

---

### Q8. Best solution for N+1?

Depends on the use case:

✔ Fetch Join

✔ Entity Graph

✔ DTO Projection

✔ Batch Fetching

---

# Visualization

```
Student

      │

      ▼

Hibernate

      │

 LAZY / EAGER

      │

      ▼

Database

      │

      ▼

Entity

OR

Proxy
```

---

# 📌 Summary

FetchType

↓

LAZY

↓

EAGER

↓

Hibernate Proxy

↓

LazyInitializationException

↓

Fetch Join

↓

EntityGraph

↓

Batch Fetching

↓

DTO Projection

↓

Production Performance