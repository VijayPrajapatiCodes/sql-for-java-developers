# 📚 Lecture 6 - Repository (CrudRepository, PagingAndSortingRepository & JpaRepository)

---

# 🎯 What is Repository?

Repository is an interface that acts as a bridge between the Java Application and the Database.

It hides all JDBC and SQL complexity.

Without Repository

```
Java

↓

Connection

↓

PreparedStatement

↓

SQL

↓

Database
```

With Repository

```
Java

↓

Repository

↓

Hibernate

↓

JDBC

↓

Database
```

---

# Why Repository?

Suppose we want to save one Student.

Without Spring Data JPA

```java
Connection

PreparedStatement

INSERT

Close Connection
```

Hundreds of lines.

With Repository

```java
repository.save(student);
```

Done.

---

# Repository Architecture

```
Controller

↓

Service

↓

Repository

↓

Hibernate

↓

JDBC

↓

Database
```

---

# Repository Hierarchy ⭐⭐⭐⭐⭐

Spring Data provides multiple repository interfaces.

```
Repository
        │
        ▼
CrudRepository
        │
        ▼
PagingAndSortingRepository
        │
        ▼
JpaRepository
```

Every child inherits methods from its parent.

---

# 1. Repository

Marker Interface.

```java
Repository<T,ID>
```

Almost never used directly.

Purpose

↓

Identify Repository.

---

# 2. CrudRepository

Provides

```
Create

Read

Update

Delete
```

methods.

Example

```java
public interface StudentRepository
extends CrudRepository<Student,Long>{

}
```

---

# Built-in CRUD Methods

Save

```java
save(entity)
```

Find by Id

```java
findById(id)
```

Find All

```java
findAll()
```

Delete

```java
delete(entity)
```

Delete by Id

```java
deleteById(id)
```

Exists

```java
existsById(id)
```

Count

```java
count()
```

---

# save()

Most important method.

```java
repository.save(student);
```

Internally

If ID == null

↓

INSERT

Else

↓

UPDATE

---

# Visualization

```
save()

↓

ID Null?

↓

YES

↓

INSERT

↓

NO

↓

UPDATE
```

---

# findById()

```java
Optional<Student> student

=

repository.findById(1L);
```

Returns

```
Optional
```

Why?

Because

ID may not exist.

---

# Optional

Instead of

```
null
```

Spring returns

```
Optional<Student>
```

Safe.

Example

```java
Student student =

repository.findById(1L)

.orElseThrow();
```

---

# findAll()

Returns

```java
List<Student>
```

Example

```java
List<Student> students

=

repository.findAll();
```

---

# delete()

```java
repository.delete(student);
```

Generates

```sql
DELETE
FROM students
WHERE id=?
```

---

# deleteById()

```java
repository.deleteById(5L);
```

Deletes directly by ID.

---

# count()

```java
long total =

repository.count();
```

Generated SQL

```sql
SELECT COUNT(*)
```

---

# existsById()

```java
boolean exists =

repository.existsById(10L);
```

Returns

```
true

or

false
```

---

# CrudRepository Summary

```
save()

↓

findById()

↓

findAll()

↓

delete()

↓

deleteById()

↓

count()

↓

existsById()
```

---

# PagingAndSortingRepository

Adds

```
Pagination

Sorting
```

Example

```java
findAll(Pageable pageable)

findAll(Sort sort)
```

Useful

↓

Large Data.

---

# JpaRepository ⭐⭐⭐⭐⭐

Most powerful Repository.

Extends

```
PagingAndSortingRepository

↓

CrudRepository
```

Adds extra methods.

Example

```java
public interface StudentRepository

extends JpaRepository<Student,Long>{

}
```

Industry Standard.

---

# Extra JpaRepository Methods

Save All

```java
saveAll(list)
```

Flush

```java
flush()
```

Save And Flush

```java
saveAndFlush(entity)
```

Delete All

```java
deleteAll()
```

Batch Delete

```java
deleteAllInBatch()
```

Reference

```java
getReferenceById(id)
```

---

# saveAll()

Insert

100 Students

```java
repository.saveAll(list);
```

Very useful.

---

# flush()

Immediately synchronizes

Persistence Context

↓

Database.

Transaction

Still Active.

---

# saveAndFlush()

```java
repository.saveAndFlush(student);
```

Equivalent

```
save()

↓

flush()
```

---

# getReferenceById()

Returns

Lazy Proxy.

Database query may happen only when the entity's state is actually accessed.

Useful when only a reference is needed.

---

# Internal Working ⭐⭐⭐⭐⭐

Suppose

```java
repository.save(student);
```

Flow

```
Student

↓

Repository

↓

SimpleJpaRepository

↓

EntityManager

↓

Hibernate

↓

JDBC

↓

Database
```

Spring creates the implementation automatically.

We only write

```
Interface
```

No implementation required.

---

# How Spring Creates Repository?

You wrote

```java
interface StudentRepository

extends JpaRepository
```

During startup

Spring Boot

↓

Scans Repository

↓

Creates Proxy Object

↓

Injects Bean

↓

Ready.

No class implementation written by us.

---

# Repository vs DAO

| DAO | Repository |
|------|------------|
| Traditional Pattern | Spring Data Pattern |
| Manual Implementation | Auto Implementation |
| More Boilerplate | Very Less Code |
| SQL Written Manually | Generated Automatically |
| Flexible | Faster Development |

---

# Real World Example

Student Registration

```
Controller

↓

StudentService

↓

StudentRepository

↓

Hibernate

↓

JDBC

↓

MySQL
```

---

# Best Practices

✔ Always use JpaRepository.

✔ Return Optional.

✔ Keep Business Logic in Service.

✔ Keep Repository only for Database Access.

✔ Prefer Pagination for Large Data.

---

# Common Mistakes

❌ Writing business logic inside Repository.

❌ Returning null instead of Optional.

❌ Fetching entire tables unnecessarily.

❌ Ignoring Pagination.

❌ Calling save() repeatedly inside loops instead of saveAll() when appropriate.

---

# Interview Questions

### Q1. What is Repository?

Repository is a Spring Data abstraction that simplifies database operations.

---

### Q2. Difference between CrudRepository and JpaRepository?

JpaRepository extends CrudRepository and provides additional JPA-specific features like flushing and batch operations.

---

### Q3. Which Repository is used in Spring Boot?

```
JpaRepository
```

---

### Q4. What does save() do?

Insert if the entity is new.

Update if the entity already exists.

---

### Q5. Why does findById() return Optional?

To safely handle the possibility that the entity does not exist.

---

### Q6. What is saveAll()?

Saves multiple entities in one call.

---

### Q7. Does Spring generate Repository implementation?

Yes.

Spring Data creates a proxy implementation automatically at startup.

---

### Q8. What is the difference between save() and saveAndFlush()?

save() schedules the change.

saveAndFlush() immediately flushes changes to the database while the transaction remains active.

---

# Visualization

```
Controller

      │

      ▼

Service

      │

      ▼

StudentRepository

      │

      ▼

SimpleJpaRepository

      │

      ▼

EntityManager

      │

      ▼

Hibernate

      │

      ▼

JDBC

      │

      ▼

MySQL
```

---

# 📌 Summary

Repository

↓

CrudRepository

↓

PagingAndSortingRepository

↓

JpaRepository

↓

save()

↓

findById()

↓

findAll()

↓

delete()

↓

Spring Generated Proxy

↓

Most Used Spring Data Interface