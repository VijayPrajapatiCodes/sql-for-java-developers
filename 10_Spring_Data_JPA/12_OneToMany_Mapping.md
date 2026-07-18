# 📚 Lecture 12 - One-to-Many & Many-to-One Mapping

---

# 🎯 What is One-to-Many Mapping?

One record of Table A is associated with multiple records of Table B.

Example

```
Department

↓

Many

↓

Students
```

One Department

↓

Many Students

But

One Student

↓

Only One Department

---

# Real World Examples

Department

↓

Students

-------------------

Customer

↓

Orders

-------------------

Category

↓

Products

-------------------

Company

↓

Employees

-------------------

Teacher

↓

Courses

---

# Database Design

departments

| id | name |
|----|------|
|1|CSE|
|2|ECE|

-------------------------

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

Many Side
```

The foreign key is stored in the

```
Many Side
```

table.

---

# Relationship Visualization

```
Department

        1

        │

        │

        ▼

Student

Student

Student

Student
```

---

# JPA Mapping

Department

```java
@OneToMany
private List<Student> students;
```

Student

```java
@ManyToOne
private Department department;
```

---

# @OneToMany

Represents

```
One

↓

Many
```

Example

```java
@OneToMany
private List<Student> students;
```

Package

```java
import jakarta.persistence.OneToMany;
```

---

# @ManyToOne

Represents

```
Many

↓

One
```

Example

```java
@ManyToOne
private Department department;
```

Package

```java
import jakarta.persistence.ManyToOne;
```

---

# Important Rule ⭐⭐⭐⭐⭐

The

```
@ManyToOne

Side

↓

Owns

The Relationship
```

Because

Foreign Key

Exists

Here.

---

# Why?

Database

```
students

↓

department_id
```

Foreign Key

is inside

```
Student
```

Therefore

```
Student

↓

Owner
```

---

# Unidirectional Mapping

Department

```java
@Entity
public class Department{

    @Id
    @GeneratedValue(strategy=GenerationType.IDENTITY)
    private Long id;

    private String name;

    @OneToMany
    @JoinColumn(name="department_id")
    private List<Student> students;

}
```

Student

```
No Reference
```

Navigation

```
Department

↓

Students
```

Only.

---

# Generated SQL

```
Department

↓

Student

↓

department_id
```

Hibernate manages the foreign key using the `@JoinColumn` defined on the collection.

---

# Bidirectional Mapping ⭐⭐⭐⭐⭐

Department

```java
@Entity
public class Department{

    @Id
    @GeneratedValue(strategy=GenerationType.IDENTITY)
    private Long id;

    private String name;

    @OneToMany(
        mappedBy="department"
    )
    private List<Student> students;

}
```

Student

```java
@Entity
public class Student{

    @Id
    @GeneratedValue(strategy=GenerationType.IDENTITY)
    private Long id;

    private String name;

    @ManyToOne
    @JoinColumn(name="department_id")
    private Department department;

}
```

Now

```
Department

↓

Students

↓

Department
```

Both directions available.

---

# mappedBy ⭐⭐⭐⭐⭐

Example

```java
@OneToMany(
mappedBy="department"
)
```

Means

```
Department

Does NOT Own

Relationship
```

Owner

↓

Student

because

```
@JoinColumn

Exists

There
```

---

# Internal Working

```
Department

↓

@OneToMany

↓

Student

↓

@ManyToOne

↓

@JoinColumn

↓

Foreign Key

↓

Database
```

---

# Saving Data

```java
Department cse = new Department();
cse.setName("CSE");

Student s1 = new Student();
s1.setName("Vijay");

Student s2 = new Student();
s2.setName("Rahul");

s1.setDepartment(cse);
s2.setDepartment(cse);

cse.setStudents(
List.of(s1,s2)
);
```

If cascade is configured on the Department side,

```java
departmentRepository.save(cse);
```

will persist the department and its students.

---

# Cascade

```java
@OneToMany(

cascade=CascadeType.ALL
)
```

Save Parent

↓

Save Children

Automatically.

---

# Fetch Type ⭐⭐⭐⭐⭐

@OneToMany

Default

```
LAZY
```

@ManyToOne

Default

```
EAGER
```

Important Interview Question.

---

# Why LAZY?

Suppose

Department

↓

50000 Students

Should every student load?

No.

Only when needed.

---

# LAZY Example

```java
Department department

=

repository.findById(1L)

.orElseThrow();
```

Initially

```
Department

Loaded

Students

Not Loaded
```

When

```java
department.getStudents();
```

Now

Students

Loaded.

---

# EAGER Example

Student

↓

Department

Immediately Loaded

because

@ManyToOne

defaults to

```
EAGER
```

---

# orphanRemoval

```java
@OneToMany(

orphanRemoval=true
)
```

Suppose

```java
department

.getStudents()

.remove(student);
```

If the removed student is no longer referenced by the relationship, Hibernate will delete it from the database during synchronization.

---

# Generated SQL

Insert Department

```sql
INSERT INTO departments
(name)

VALUES

('CSE');
```

Insert Student

```sql
INSERT INTO students
(name,department_id)

VALUES

('Vijay',1);
```

---

# Common Mistake

❌

Only

```java
department

.getStudents()

.add(student);
```

Not Enough.

Also

```java
student

.setDepartment(

department

);
```

must be called.

Otherwise

Relationship

Breaks

inside Java Memory.

---

# Helper Method ⭐⭐⭐⭐⭐

Industry Best Practice

```java
public void addStudent(
Student student
){

students.add(student);

student.setDepartment(this);

}
```

Now

Both Sides

Always

Remain

Synchronized.

Similarly,

```java
public void removeStudent(Student student) {
    students.remove(student);
    student.setDepartment(null);
}
```

---

# N+1 Query Problem (Introduction)

Suppose

```
100 Departments
```

Hibernate executes

```
1 Query

↓

Departments
```

Then

```
100 Queries

↓

Students
```

Total

```
101 Queries
```

This is called

```
N+1 Problem
```

We'll study solutions (fetch joins, entity graphs, batch fetching) in the Performance Optimization module.

---

# Best Practices

✔ Keep `@ManyToOne` as the owning side.

✔ Prefer Bidirectional Mapping only when needed.

✔ Use LAZY for collections.

✔ Use helper methods.

✔ Use Cascade carefully.

---

# Common Mistakes

❌ Forgetting `mappedBy`.

❌ Forgetting to synchronize both sides.

❌ EAGER loading huge collections.

❌ Using `CascadeType.ALL` without understanding delete behavior.

❌ Returning entities with bidirectional relationships directly from REST APIs, which can cause infinite JSON recursion unless handled with techniques like `@JsonManagedReference`, `@JsonBackReference`, or DTOs.

---

# Interview Questions

### Q1. What is One-to-Many Mapping?

One parent is associated with multiple child entities.

---

### Q2. Which side owns the relationship?

```
@ManyToOne
```

side.

---

### Q3. Why?

Because the foreign key exists on the many side.

---

### Q4. What is `mappedBy`?

It marks the inverse side and points to the owning field.

---

### Q5. Default FetchType of `@OneToMany`?

```
LAZY
```

---

### Q6. Default FetchType of `@ManyToOne`?

```
EAGER
```

---

### Q7. What is orphanRemoval?

Automatically removes child entities that are no longer associated with the parent.

---

### Q8. What is the N+1 Query Problem?

A performance issue where loading parent entities triggers many additional queries for child entities.

---

# Visualization

```
Department

 id
 name

        │

@OneToMany

        │

──────────────

Student

 id
 name
 department_id

@ManyToOne
```

---

# 📌 Summary

One-to-Many

↓

@OneToMany

↓

@ManyToOne

↓

@JoinColumn

↓

mappedBy

↓

Owner = Many Side

↓

LAZY

↓

Cascade

↓

orphanRemoval

↓

N+1 Problem