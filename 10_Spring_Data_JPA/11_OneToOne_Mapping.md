# 📚 Lecture 11 - One-to-One Mapping

---

# 🎯 What is One-to-One Mapping?

One record of Table A is associated with exactly one record of Table B.

```
Student

↓

One

↓

Laptop
```

One Student

↓

One Laptop

One Laptop

↓

One Student

---

# Real World Examples

Person

↔

Passport

----------------------

User

↔

Profile

----------------------

Employee

↔

Parking Space

----------------------

Student

↔

Laptop

---

# Database Design

students

| id | name |
|----|------|
|1|Vijay|
|2|Rahul|

-------------------------

laptops

| id | brand | student_id |
|----|--------|------------|
|101|Dell|1|
|102|HP|2|

Notice

```
student_id

↓

Foreign Key

+

Unique Constraint
```

Unique ensures one laptop belongs to only one student.

---

# JPA Mapping

Student

```java
@Entity
public class Student{

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;

    @OneToOne
    @JoinColumn(name="laptop_id")
    private Laptop laptop;

}
```

Laptop

```java
@Entity
public class Laptop{

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String brand;

}
```

---

# @OneToOne

Marks a one-to-one relationship.

```java
@OneToOne
private Laptop laptop;
```

Meaning

```
One Student

↓

One Laptop
```

Package

```java
import jakarta.persistence.OneToOne;
```

---

# @JoinColumn ⭐⭐⭐⭐⭐

Specifies the foreign key column.

```java
@JoinColumn(name="laptop_id")
```

Generated Table

students

| id | name | laptop_id |
|----|------|-----------|
|1|Vijay|101|

`laptop_id` references `laptops.id`.

---

# Internal Working

```
Student Entity

↓

@OneToOne

↓

Hibernate

↓

Foreign Key Created

↓

Database
```

---

# Saving Data

```java
Laptop laptop = new Laptop();
laptop.setBrand("Dell");

Student student = new Student();
student.setName("Vijay");
student.setLaptop(laptop);
```

Without Cascade

```
Save Laptop

↓

Save Student
```

Otherwise you'll get an error because the referenced Laptop has not been persisted yet.

---

# Cascade ⭐⭐⭐⭐⭐

```java
@OneToOne(
cascade = CascadeType.ALL
)
@JoinColumn(name="laptop_id")
private Laptop laptop;
```

Now

```java
repository.save(student);
```

Automatically

```
Student Saved

↓

Laptop Saved
```

---

# Fetch Type

Default for `@OneToOne`

```
EAGER
```

Meaning

```
Student Loaded

↓

Laptop Loaded
```

You can change it

```java
@OneToOne(fetch = FetchType.LAZY)
```

Now

Laptop loads only when accessed.

---

# Why Prefer LAZY?

Suppose

Student

↓

Laptop

↓

Warranty

↓

Manufacturer

↓

Address

With EAGER

Everything loads.

Memory

↓

Slow

Large object graphs can become expensive.

---

# LAZY Visualization

```
Student

↓

Loaded

Laptop

↓

Not Loaded

↓

student.getLaptop()

↓

Now Loaded
```

---

# Owning Side ⭐⭐⭐⭐⭐

The entity containing

```
@JoinColumn
```

is called

```
Owning Side
```

Example

```java
Student

↓

@JoinColumn

↓

Owner
```

Only the owning side updates the foreign key.

---

# Inverse Side

Uses

```java
mappedBy
```

Example

```java
@OneToOne(
mappedBy="laptop"
)
private Student student;
```

Hibernate understands

```
Student owns

Relationship
```

No extra foreign key column is created on the inverse side.

---

# Bidirectional Mapping

Student

```java
@OneToOne(
cascade=CascadeType.ALL
)
@JoinColumn(name="laptop_id")
private Laptop laptop;
```

Laptop

```java
@OneToOne(
mappedBy="laptop"
)
private Student student;
```

Navigation

```
Student

↓

Laptop

↓

Student
```

Both directions are available.

---

# Unidirectional Mapping

Only

```java
Student

↓

Laptop
```

Laptop

↓

No reference back.

Simpler and often sufficient.

---

# Generated SQL

Insert Laptop

```sql
INSERT INTO laptops
(brand)

VALUES

('Dell');
```

Insert Student

```sql
INSERT INTO students
(name,laptop_id)

VALUES

('Vijay',1);
```

---

# Deleting Student

If

```java
CascadeType.REMOVE
```

or

```
CascadeType.ALL
```

Then

```
Delete Student

↓

Delete Laptop
```

Use with care because deleting one entity may remove another entity automatically.

---

# Orphan Removal

```java
@OneToOne(
orphanRemoval = true
)
```

Suppose

```java
student.setLaptop(null);
```

Then

```
Laptop Deleted
```

Automatically if it becomes an orphan.

---

# Complete Example

Student

```java
@Entity
public class Student{

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;

    @OneToOne(
        cascade = CascadeType.ALL,
        fetch = FetchType.LAZY
    )
    @JoinColumn(name="laptop_id")
    private Laptop laptop;

}
```

Laptop

```java
@Entity
public class Laptop{

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String brand;

    @OneToOne(mappedBy="laptop")
    private Student student;

}
```

---

# Common Mistakes

❌ Forgetting `@JoinColumn`.

❌ Using EAGER without considering performance.

❌ Forgetting to keep both sides of a bidirectional relationship synchronized in Java.

Example

```java
student.setLaptop(laptop);
laptop.setStudent(student);
```

Keeping both references consistent avoids confusing application state.

❌ Misusing `CascadeType.ALL` when child entities have an independent lifecycle.

---

# Best Practices

✔ Prefer LAZY loading unless EAGER is truly needed.

✔ Use Cascade carefully.

✔ Keep both sides synchronized in bidirectional mappings.

✔ Use meaningful foreign key names.

✔ Use orphanRemoval only when the child should not exist independently.

---

# Interview Questions

### Q1. What is One-to-One Mapping?

A relationship where one record is associated with exactly one record in another table.

---

### Q2. What does `@OneToOne` do?

It maps a one-to-one relationship between two entities.

---

### Q3. What is `@JoinColumn`?

It defines the foreign key column on the owning side.

---

### Q4. What is the Owning Side?

The entity containing `@JoinColumn`.

---

### Q5. What is `mappedBy`?

It marks the inverse side and points to the field that owns the relationship.

---

### Q6. What is the default FetchType?

```
EAGER
```

---

### Q7. Why is LAZY often preferred?

It loads related data only when needed, reducing unnecessary database access and memory usage.

---

### Q8. What is `CascadeType.ALL`?

It propagates all persistence operations (persist, merge, remove, refresh, detach) from the parent entity to the associated entity.

---

### Q9. What is `orphanRemoval = true`?

It automatically removes a child entity that is no longer referenced by its parent.

---

# Visualization

```
Student

 id
 name
 laptop_id

        │

        ▼

@OneToOne

        │

        ▼

Laptop

 id
 brand
```

---

# 📌 Summary

One-to-One

↓

@OneToOne

↓

@JoinColumn

↓

Foreign Key

↓

Cascade

↓

FetchType

↓

Owning Side

↓

mappedBy

↓

orphanRemoval

↓

Foundation of Entity Relationships