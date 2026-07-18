# 📚 Lecture 17 - Entity Relationships (Master Guide)

---

# 🎯 What is Entity Relationship?

An Entity Relationship defines

```
How

One Entity

Is Connected

To

Another Entity
```

Example

```
Student

↓

Department
```

Student

knows

Department.

---

# Why Relationships?

Real World

Everything

Is Connected.

Example

```
Customer

↓

Orders

↓

Products

↓

Category

↓

Supplier
```

Without Relationships

Impossible

To Build

Real Applications.

---

# Types of Relationships

There are

```
4

Major

Relationships
```

```
1.

OneToOne

2.

OneToMany

3.

ManyToOne

4.

ManyToMany
```

---

# OneToOne

Example

```
Person

↓

Passport
```

One Person

↓

One Passport

Annotation

```java
@OneToOne
```

Foreign Key

```
Either Table
```

Depending

Owner.

---

# OneToMany

Example

```
Department

↓

Students
```

One Department

↓

Many Students

Annotation

```java
@OneToMany
```

Usually

Inverse Side.

---

# ManyToOne

Example

```
Student

↓

Department
```

Many Students

↓

One Department

Annotation

```java
@ManyToOne
```

Usually

Owning Side.

---

# ManyToMany

Example

```
Student

↓

Courses

↑

Many
```

Annotation

```java
@ManyToMany
```

Uses

Join Table.

---

# Relationship Comparison

| Relationship | Example | Foreign Key |
|--------------|----------|-------------|
| OneToOne | User → Profile | One FK |
| OneToMany | Department → Students | Many Table |
| ManyToOne | Student → Department | Child Table |
| ManyToMany | Student ↔ Course | Join Table |

---

# Decision Tree ⭐⭐⭐⭐⭐

Question

```
One Object

Can Have

Only One?

```

Yes

↓

```
OneToOne
```

------------------

Question

```
One Parent

Many Children?

```

Yes

↓

```
OneToMany

+

ManyToOne
```

------------------

Question

```
Many

Both Sides?

```

Yes

↓

```
ManyToMany
```

---

# Database Visualization

OneToOne

```
User

↓

Profile
```

------------------

OneToMany

```
Department

↓

Student

Student

Student
```

------------------

ManyToMany

```
Student

↓

Enrollment

↓

Course
```

---

# Foreign Key Rules ⭐⭐⭐⭐⭐

Always

Remember

```
Foreign Key

Lives

On

Many Side
```

Example

```
Department

↓

Students
```

Foreign Key

```
department_id
```

Inside

```
Student
```

---

# Owning Side

Owning Side

Controls

Relationship.

Contains

```
@JoinColumn

OR

@JoinTable
```

Examples

```
@ManyToOne

↓

Owner
```

```
@OneToOne

With JoinColumn

↓

Owner
```

```
@ManyToMany

With JoinTable

↓

Owner
```

---

# Inverse Side

Uses

```java
mappedBy
```

Purpose

```
No Duplicate

Foreign Key

No Duplicate

Join Table
```

---

# Unidirectional

Only

One Direction.

```
Department

↓

Students
```

Student

Cannot

Access

Department

(if not mapped).

---

# Bidirectional

Both

Directions.

```
Department

↓

Students

↓

Department
```

---

# JoinColumn vs JoinTable ⭐⭐⭐⭐⭐

@JoinColumn

Used

For

```
OneToOne

ManyToOne
```

and some unidirectional `OneToMany` mappings.

Example

```java
@JoinColumn(
name="department_id"
)
```

---

@JoinTable

Used

For

```
ManyToMany
```

Example

```java
@JoinTable(
name="student_courses"
)
```

---

# Relationship Internals

Java Objects

↓

Hibernate

↓

Persistence Context

↓

Dirty Checking

↓

SQL

↓

Database

Hibernate tracks changes to managed entities and synchronizes them with the database during flush/commit.

---

# Relationship Lifecycle

```
Create

↓

Persist

↓

Fetch

↓

Update

↓

Delete
```

Cascade

Can

Propagate

Operations.

---

# Choosing the Right Relationship ⭐⭐⭐⭐⭐

Use

```
OneToOne
```

When

```
Exactly

One

Object.
```

Examples

Passport

Profile

License

----------------------

Use

```
OneToMany

+

ManyToOne
```

When

```
Parent

↓

Children
```

Examples

Orders

Products

Employees

Students

----------------------

Use

```
ManyToMany
```

Only

If

Relationship

Has

No Extra Information.

Otherwise

Create

Join Entity.

---

# Industry Rule ⭐⭐⭐⭐⭐

Instead of

```
Student

⇄

Course
```

Use

```
Student

↓

Enrollment

↓

Course
```

Enrollment

Stores

```
Grade

Attendance

Fees

Joining Date

Status
```

Industry

Mostly

Uses

This

Pattern.

---

# Performance Tips ⭐⭐⭐⭐⭐

✔ Prefer

```
LAZY
```

for collections.

✔ Avoid

```
EAGER
```

everywhere.

✔ Use

```
Fetch Join
```

for required associations.

✔ Use

```
DTO
```

for REST APIs.

✔ Avoid

```
N+1
```

Queries.

---

# Common Mistakes

❌ Wrong Relationship Selection.

❌ Forgetting

```
mappedBy
```

❌ Returning Entities

Directly

From APIs.

❌ CascadeType.ALL

Everywhere.

❌ Using ManyToMany

Instead

Of Join Entity.

❌ Not synchronizing both sides of bidirectional relationships.

---

# Entity Relationship Flow

```
Entity

↓

Annotation

↓

Hibernate

↓

SQL

↓

Database

↓

Fetch

↓

Proxy / Entity

↓

Application
```

---

# Best Practices

✔ Design Database First.

✔ Then Create Entities.

✔ Prefer Bidirectional Only When Needed.

✔ Keep Relationships Small.

✔ Use DTOs.

✔ Keep Owner Side Correct.

✔ Write Helper Methods.

✔ Monitor Generated SQL.

---

# Interview Questions

### Q1. What are the four relationship types?

```
OneToOne

OneToMany

ManyToOne

ManyToMany
```

---

### Q2. Which side owns the relationship?

The side containing

```
@JoinColumn

or

@JoinTable
```

---

### Q3. Why use mappedBy?

To mark the inverse side and avoid duplicate relationship mappings.

---

### Q4. Where does the Foreign Key exist?

Usually

```
Many Side
```

---

### Q5. When should ManyToMany be avoided?

When the relationship itself has business data (like grade, quantity, enrollment date, status, etc.).

---

### Q6. What is the Join Entity Pattern?

Replacing

```
ManyToMany
```

with

```
OneToMany

+

ManyToOne
```

using an intermediate entity.

---

### Q7. Which relationship is used most in Spring Boot?

```
OneToMany

+

ManyToOne
```

---

### Q8. Why are DTOs preferred?

To avoid exposing entities directly, reduce unnecessary data loading, and prevent serialization issues.

---

# Visualization

```
                 OneToOne
              User → Profile

                    │

                    ▼

OneToMany ←→ ManyToOne

Department ←→ Student

                    │

                    ▼

             ManyToMany

Student ←→ Enrollment ←→ Course
```

---

# 📌 Complete Summary

```
Entity Relationships

        │

        ├── OneToOne
        │      ↓
        │   Passport
        │
        ├── OneToMany
        │      ↓
        │   Department → Students
        │
        ├── ManyToOne
        │      ↓
        │   Student → Department
        │
        └── ManyToMany
               ↓
        Student → Enrollment → Course

↓

@JoinColumn

↓

@JoinTable

↓

mappedBy

↓

Cascade

↓

FetchType

↓

LAZY

↓

DTO

↓

Enterprise Design
```