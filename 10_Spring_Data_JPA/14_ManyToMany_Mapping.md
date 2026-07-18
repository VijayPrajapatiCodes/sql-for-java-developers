# 📚 Lecture 14 - Many-to-Many Mapping

---

# 🎯 What is Many-to-Many Mapping?

Many records of Table A

can be associated with

Many records of Table B.

Example

```
Students

⇄

Courses
```

One Student

↓

Many Courses

One Course

↓

Many Students

---

# Real World Examples

Student

⇄

Course

--------------------

User

⇄

Role

--------------------

Movie

⇄

Actor

--------------------

Book

⇄

Author

--------------------

Doctor

⇄

Patient

---

# Database Design

students

| id | name |
|----|------|
|1|Vijay|
|2|Rahul|

----------------------

courses

| id | title |
|----|--------|
|1|Java|
|2|Spring Boot|

----------------------

student_courses

| student_id | course_id |
|------------|-----------|
|1|1|
|1|2|
|2|1|

Notice

```
Third Table

↓

Join Table
```

---

# Why Join Table?

Without Join Table

Impossible.

Because

One Student

↓

Multiple Courses

AND

One Course

↓

Multiple Students

Need

```
Bridge Table
```

---

# Visualization

```
Student

    │

    ▼

student_courses

    ▲

    │

Course
```

---

# @ManyToMany

Example

```java
@ManyToMany
private List<Course> courses;
```

Means

```
Many Students

↓

Many Courses
```

---

# @JoinTable ⭐⭐⭐⭐⭐

Defines

Join Table.

```java
@ManyToMany

@JoinTable(

name="student_courses"

)
```

Hibernate

Creates

Join Table.

---

# Complete Mapping

Student

```java
@Entity
public class Student{

@Id
@GeneratedValue(strategy=GenerationType.IDENTITY)
private Long id;

private String name;

@ManyToMany

@JoinTable(

name="student_courses",

joinColumns=@JoinColumn(

name="student_id"

),

inverseJoinColumns=@JoinColumn(

name="course_id"

)

)

private List<Course> courses;

}
```

---

# Understanding @JoinTable

```
@JoinTable

↓

Join Table Name

↓

joinColumns

↓

Current Entity FK

↓

inverseJoinColumns

↓

Other Entity FK
```

---

# Course Entity

```java
@Entity
public class Course{

@Id
@GeneratedValue(strategy=GenerationType.IDENTITY)
private Long id;

private String title;

}
```

---

# Generated Tables

students

↓

courses

↓

student_courses

Automatically.

---

# Saving Data

```java
Course java=new Course();

java.setTitle("Java");

Course spring=new Course();

spring.setTitle("Spring");

Student student=new Student();

student.setName("Vijay");

student.setCourses(

List.of(java,spring)

);
```

With

```
CascadeType.PERSIST
```

or

```
CascadeType.ALL
```

saving the student can also persist new course entities.

---

# Generated SQL

Insert Student

↓

Insert Courses

↓

Insert Join Table

```sql
INSERT INTO student_courses

(student_id,course_id)

VALUES

(1,1);

INSERT INTO student_courses

(student_id,course_id)

VALUES

(1,2);
```

---

# Bidirectional Mapping ⭐⭐⭐⭐⭐

Student

```java
@ManyToMany

@JoinTable(

...

)

private List<Course> courses;
```

Course

```java
@ManyToMany(

mappedBy="courses"

)

private List<Student> students;
```

Navigation

```
Student

↓

Course

↓

Student
```

---

# Owning Side

Entity

Containing

```
@JoinTable
```

Owns

Relationship.

---

# Inverse Side

Uses

```java
mappedBy
```

No Join Table

Created Again.

---

# FetchType

Default

```
LAZY
```

for

```
@ManyToMany
```

Reason

Large Collections.

---

# Change to EAGER

```java
@ManyToMany(

fetch=FetchType.EAGER

)
```

Possible

But

Usually

Avoid.

---

# Cascade

Common

```java
cascade={

CascadeType.PERSIST,

CascadeType.MERGE

}
```

Avoid

```
CascadeType.REMOVE
```

Why?

Suppose

```
100 Students

↓

Java Course
```

Delete

One Student

Should NOT

Delete

Java Course.

---

# Helper Method ⭐⭐⭐⭐⭐

```java
public void addCourse(

Course course

){

courses.add(course);

course

.getStudents()

.add(this);

}
```

Keeps

Both Sides

Synchronized.

---

# Internal Working

Student

↓

@ManyToMany

↓

@JoinTable

↓

Hibernate

↓

Join Table

↓

Database

---

# Common Problems

Suppose

Enrollment

Needs

```
Enrollment Date

Grade

Status

Fees
```

Can Join Table

Store These?

```
NO
```

A plain `@ManyToMany` join table only contains the foreign keys managed by JPA.

---

# Industry Solution ⭐⭐⭐⭐⭐

Instead of

```
Student

⇄

Course
```

Create

```
Student

↓

Enrollment

↓

Course
```

Enrollment

Becomes

Entity.

Example

```
Enrollment

id

student

course

enrollmentDate

grade

status
```

Now

Unlimited

Fields

Possible.

This pattern is often called the **Join Entity Pattern** and is preferred in enterprise applications when the relationship has its own attributes.

---

# Why Industry Avoids Direct ManyToMany?

✔ Difficult To Extend

✔ No Extra Columns

✔ Less Flexible

✔ Harder Auditing

✔ Harder Soft Delete

Therefore

```
Join Entity

Preferred
```

---

# Best Practices

✔ Prefer Join Entity for complex domains.

✔ Use LAZY loading.

✔ Avoid CascadeType.REMOVE.

✔ Keep both sides synchronized.

✔ Use Set instead of List when duplicates should not be allowed.

---

# Common Mistakes

❌ Using ManyToMany everywhere.

❌ Forgetting mappedBy.

❌ Using EAGER.

❌ Returning entities directly from REST APIs causing infinite recursion.

❌ Ignoring Join Entity Pattern.

---

# Interview Questions

### Q1. What is Many-to-Many Mapping?

Many records relate to many records through a join table.

---

### Q2. Why is Join Table required?

To store the relationships between both entities.

---

### Q3. What is @JoinTable?

Defines the bridge table and foreign key columns.

---

### Q4. What is joinColumns?

Foreign key of the owning entity.

---

### Q5. What is inverseJoinColumns?

Foreign key of the other entity.

---

### Q6. Default FetchType?

```
LAZY
```

---

### Q7. Should CascadeType.REMOVE be used?

Generally No.

---

### Q8. Why is direct ManyToMany avoided?

Because relationship tables often need additional business fields.

---

### Q9. What is the Join Entity Pattern?

Replacing a direct ManyToMany with two relationships:

```
Student

↓

Enrollment

↓

Course
```

---

# Visualization

```
Student

 id
 name

      │

@JoinTable

      │

student_courses

 student_id
 course_id

      │

      ▼

Course

 id
 title
```

---

# 📌 Summary

ManyToMany

↓

@JoinTable

↓

joinColumns

↓

inverseJoinColumns

↓

Join Table

↓

mappedBy

↓

LAZY

↓

Join Entity Pattern

↓

Enterprise Best Practice