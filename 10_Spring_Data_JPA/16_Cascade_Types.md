# 📚 Lecture 16 - Cascade Types

---

# 🎯 What is Cascade?

Cascade means

```
Parent Operation

↓

Automatically

Applied

To Child
```

Without Cascade

```
Parent Save

↓

Child Not Saved
```

With Cascade

```
Parent Save

↓

Child Save
```

Automatically.

---

# Why Cascade?

Suppose

```
Department

↓

Students
```

You save Department.

Should you manually save

```
Student 1

Student 2

Student 3
```

Every Time?

```
No
```

Cascade solves this problem.

---

# Without Cascade

```java
Department department = new Department();

Student student = new Student();

student.setDepartment(department);

departmentRepository.save(department);
```

Result

```
Department Saved

↓

Student Not Saved
```

If Student is a new entity and the relationship requires it to exist, Hibernate may throw a `TransientObjectException` depending on the mapping.

---

# With Cascade

```java
@OneToMany(
cascade = CascadeType.ALL
)
private List<Student> students;
```

Now

```java
departmentRepository.save(department);
```

Automatically

```
Department Saved

↓

Students Saved
```

---

# Cascade Types

JPA provides

```
PERSIST

MERGE

REMOVE

REFRESH

DETACH

ALL
```

---

# 1. CascadeType.PERSIST ⭐⭐⭐⭐⭐

Meaning

```
Save Parent

↓

Save Child
```

Example

```java
@OneToMany(
cascade = CascadeType.PERSIST
)
```

SQL

```sql
INSERT INTO department ...

INSERT INTO student ...
```

---

# 2. CascadeType.MERGE ⭐⭐⭐⭐⭐

Meaning

```
Update Parent

↓

Update Child
```

Example

```java
@OneToMany(
cascade = CascadeType.MERGE
)
```

When a detached graph is merged, merge is propagated to the associated child entities.

---

# 3. CascadeType.REMOVE ⭐⭐⭐⭐⭐

Meaning

```
Delete Parent

↓

Delete Child
```

Example

```java
@OneToMany(
cascade = CascadeType.REMOVE
)
```

Delete

Department

↓

Students

Deleted.

---

# Should REMOVE Always Be Used?

```
NO
```

Suppose

```
Customer

↓

Orders
```

Maybe

OK.

But

```
Student

↓

Department
```

Deleting

One Student

Should

NOT

Delete

Department.

Choose REMOVE only when the child's lifecycle truly depends on the parent.

---

# 4. CascadeType.REFRESH

Meaning

Reload

Entity

From Database.

Suppose

Database Changed.

```java
entityManager.refresh(student);
```

If REFRESH is cascaded,

Children

Also

Refresh.

---

# 5. CascadeType.DETACH

Meaning

Remove Entity

From

Persistence Context.

Detached Entities

Are

Not

Tracked.

With Cascade

Children

Also

Detach.

---

# 6. CascadeType.ALL ⭐⭐⭐⭐⭐

Equivalent To

```
PERSIST

+

MERGE

+

REMOVE

+

REFRESH

+

DETACH
```

Everything

Propagates.

---

# Visualization

```
Parent

↓

Cascade

↓

Child

↓

Same Operation
```

---

# Internal Working

```
Department

↓

save()

↓

Hibernate

↓

Checks Cascade

↓

Student

↓

save()

↓

Database
```

---

# Cascade with OneToOne

```java
@OneToOne(

cascade=CascadeType.ALL
)
```

Save

Person

↓

Passport

Saved.

---

# Cascade with OneToMany

```java
@OneToMany(

cascade=CascadeType.ALL
)
```

Save

Department

↓

Students

Saved.

---

# Cascade with ManyToOne

Generally

Avoid

```
CascadeType.REMOVE
```

Reason

```
Many Students

↓

One Department
```

Deleting One Student

Should

Not Delete

Department.

---

# Cascade with ManyToMany

Usually

Use

```
PERSIST

MERGE
```

Avoid

```
REMOVE
```

because associated entities are often shared.

---

# Orphan Removal vs Cascade REMOVE ⭐⭐⭐⭐⭐

Many students confuse these.

Cascade REMOVE

```
Delete Parent

↓

Delete Child
```

Orphan Removal

```
Child Removed

From Collection

↓

Delete Child
```

Example

```java
department.getStudents().remove(student);
```

If

```java
orphanRemoval=true
```

Student

Deleted.

Parent

Still Exists.

---

# Difference

| Cascade REMOVE | Orphan Removal |
|----------------|----------------|
| Parent deleted | Child removed from relationship |
| Child also deleted | Orphan child deleted |
| Trigger = remove(parent) | Trigger = remove child from collection / clear relationship |

---

# Entity Lifecycle

```
Transient

↓

Persist

↓

Managed

↓

Detach

↓

Detached

↓

Merge

↓

Managed

↓

Remove

↓

Deleted
```

Cascade propagates these lifecycle operations to associated entities when configured.

---

# Generated SQL

Save

```sql
INSERT INTO department ...

INSERT INTO student ...
```

Update

```sql
UPDATE department ...

UPDATE student ...
```

Delete

```sql
DELETE FROM student;

DELETE FROM department;
```

The exact delete order depends on foreign key constraints.

---

# Best Practices

✔ Use `PERSIST` and `MERGE` when appropriate.

✔ Use `REMOVE` only for dependent child entities.

✔ Understand the domain before using `ALL`.

✔ Combine `orphanRemoval=true` with parent-owned child collections when children should not exist independently.

✔ Test delete operations carefully.

---

# Common Mistakes

❌ Using `CascadeType.ALL` everywhere.

❌ Using `REMOVE` on `@ManyToMany`.

❌ Using `REMOVE` on `@ManyToOne`.

❌ Confusing Cascade REMOVE with Orphan Removal.

❌ Forgetting that Cascade only propagates operations—it does not automatically keep both sides of a bidirectional relationship synchronized.

---

# Interview Questions

### Q1. What is Cascade?

Propagation of entity lifecycle operations from parent to child.

---

### Q2. What is CascadeType.PERSIST?

Saving parent also saves child.

---

### Q3. What is CascadeType.MERGE?

Merging parent also merges child.

---

### Q4. What is CascadeType.REMOVE?

Deleting parent also deletes child.

---

### Q5. What is CascadeType.ALL?

Combination of all cascade operations.

---

### Q6. Difference between Cascade REMOVE and orphanRemoval?

Cascade REMOVE triggers when the parent is removed.

orphanRemoval triggers when a child is disassociated from its parent.

---

### Q7. Should REMOVE be used on ManyToMany?

Generally No.

---

### Q8. Should REMOVE be used on ManyToOne?

Generally No.

---

# Visualization

```
Parent Entity

      │

      ▼

Cascade

      │

      ▼

Child Entity

      │

      ▼

Persist / Merge / Remove /
Refresh / Detach
```

---

# 📌 Summary

Cascade

↓

PERSIST

↓

MERGE

↓

REMOVE

↓

REFRESH

↓

DETACH

↓

ALL

↓

Orphan Removal

↓

Entity Lifecycle