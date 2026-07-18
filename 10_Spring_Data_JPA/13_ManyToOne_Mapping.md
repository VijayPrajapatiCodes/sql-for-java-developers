# 📚 Lecture 13 - Many-to-One Mapping (Deep Dive)

---

# 🎯 What is Many-to-One Mapping?

Many child entities are associated with one parent entity.

Example

```
Many Students

↓

One Department
```

Every Student belongs to

Only One Department.

But

One Department

can contain

Thousands of Students.

---

# Real World Examples

Order

↓

Customer

--------------------

Employee

↓

Department

--------------------

Product

↓

Category

--------------------

Book

↓

Publisher

--------------------

Invoice

↓

Customer

---

# Database Design

departments

| id | name |
|----|------|
|1|CSE|
|2|ECE|

-----------------------

students

| id | name | department_id |
|----|------|---------------|
|1|Vijay|1|
|2|Rahul|1|
|3|Aman|2|

Notice

```
department_id

↓

Foreign Key
```

Stored in

```
Student Table
```

---

# Why Many-to-One Owns the Relationship?

JPA follows the database.

Database

```
Student

↓

department_id
```

Since

Foreign Key

Exists Here

Student becomes

```
Owning Side
```

---

# @ManyToOne

Example

```java
@ManyToOne
@JoinColumn(name="department_id")
private Department department;
```

Meaning

```
Many Students

↓

One Department
```

---

# @JoinColumn

Defines

Foreign Key.

```java
@JoinColumn(
name="department_id"
)
```

Generated SQL

```sql
department_id
BIGINT
```

References

```
departments.id
```

---

# Internal Working

Student

↓

@ManyToOne

↓

@JoinColumn

↓

Hibernate

↓

Foreign Key

↓

Database

---

# Saving Data

```java
Department department =

departmentRepository

.findById(1L)

.orElseThrow();

Student student =

new Student();

student.setName("Vijay");

student.setDepartment(department);

studentRepository.save(student);
```

Generated SQL

```sql
INSERT INTO students
(name,department_id)

VALUES

('Vijay',1);
```

---

# FetchType ⭐⭐⭐⭐⭐

Default

```
EAGER
```

Meaning

Student

↓

Department

Automatically Loaded.

---

# Example

```java
Student student =

repository.findById(1L)

.orElseThrow();
```

Hibernate

Conceptually performs

```
Student

+

Department

Loaded
```

The exact SQL may vary. Hibernate can use a JOIN or multiple queries depending on the mapping and configuration.

---

# Change to LAZY ⭐⭐⭐⭐⭐

```java
@ManyToOne(
fetch=FetchType.LAZY
)
```

Now

Department

Loads

Only

When Needed.

---

# LAZY Example

```java
Student student =

repository.findById(1L)

.orElseThrow();
```

Initially

```
Student

Loaded

Department

Proxy
```

Later

```java
student.getDepartment();
```

Now

Hibernate

Loads

Department.

---

# Why Prefer LAZY?

Suppose

Student

↓

Department

↓

University

↓

Address

↓

Country

EAGER

Loads

Everything.

Large object graphs increase memory usage and database access.

---

# optional = false ⭐⭐⭐⭐⭐

```java
@ManyToOne(
optional=false
)
```

Meaning

Every Student

Must

Belong

To One Department.

Generated Schema

```
department_id

NOT NULL
```

This also influences JPA validation of the relationship.

---

# nullable = false

```java
@JoinColumn(
name="department_id",
nullable=false
)
```

Both

```
optional=false

+

nullable=false
```

are commonly used together to enforce a mandatory relationship at both the JPA and database levels.

---

# Cascade

Normally

Avoid

```
CascadeType.REMOVE
```

on

```
@ManyToOne
```

Why?

Suppose

```
100 Students

↓

One Department
```

Deleting one Student

Should

NOT

Delete

Department.

---

# Recommended Cascade

Usually

```
PERSIST

MERGE
```

Only if it matches your use case.

In many applications, no cascade is configured on the `@ManyToOne` side.

---

# Generated SQL

Insert

```sql
INSERT INTO students
(name,department_id)

VALUES

('Rahul',1);
```

Update

```sql
UPDATE students

SET department_id=2

WHERE id=1;
```

Delete Student

```sql
DELETE

FROM students

WHERE id=1;
```

Department

Remains

Safe.

---

# Entity State

Student

↓

Managed

↓

Department

Managed

↓

Dirty Checking

Works

For Both

if they are managed within the same persistence context.

---

# Bidirectional Mapping

Department

```java
@OneToMany(
mappedBy="department"
)
private List<Student> students;
```

Student

```java
@ManyToOne
@JoinColumn(name="department_id")
private Department department;
```

Relationship

```
Department

↓

Students

↓

Department
```

---

# Helper Method

Department

```java
public void addStudent(

Student student

){

students.add(student);

student.setDepartment(this);

}
```

Keeps

Both Sides

Synchronized.

---

# N+1 Problem

Suppose

```
1000 Students
```

Each Student

↓

Department

If LAZY

and you iterate

```java
student.getDepartment();
```

Hibernate

may execute

```
1001 Queries
```

Solutions

✔ Fetch Join

✔ Entity Graph

✔ Batch Fetching

We'll study them later.

---

# Best Practices

✔ Prefer LAZY over EAGER in many cases.

✔ Keep @ManyToOne as the owning side.

✔ Avoid CascadeType.REMOVE.

✔ Use helper methods.

✔ Use optional=false for mandatory relationships.

✔ Index foreign key columns for faster joins.

---

# Common Mistakes

❌ Using EAGER everywhere.

❌ CascadeType.ALL on @ManyToOne without understanding consequences.

❌ Forgetting to set the parent entity before saving.

❌ Returning entities directly in REST APIs without DTOs.

❌ Ignoring indexes on foreign key columns.

---

# Interview Questions

### Q1. What is Many-to-One Mapping?

Many child entities are associated with one parent entity.

---

### Q2. Which side owns the relationship?

```
@ManyToOne
```

---

### Q3. Why?

Because the foreign key exists on the child table.

---

### Q4. Default FetchType?

```
EAGER
```

---

### Q5. Why prefer LAZY?

It avoids unnecessary loading of related entities.

---

### Q6. What does optional=false mean?

The relationship is mandatory; the child must reference a parent.

---

### Q7. Should CascadeType.REMOVE be used on @ManyToOne?

Generally no, because deleting a child should not delete a shared parent.

---

### Q8. Why index foreign keys?

To improve JOIN performance and filtering on relationship columns.

---

# Visualization

```
Department

 id
 name

      ▲

      │

@ManyToOne

      │

Student

 id
 name
 department_id
```

---

# 📌 Summary

Many-to-One

↓

@ManyToOne

↓

@JoinColumn

↓

Owning Side

↓

Foreign Key

↓

FetchType

↓

optional=false

↓

Cascade

↓

LAZY

↓

Industry Standard Mapping