# 📚 Lecture 5 - Entity Lifecycle

---

# 🎯 What is Entity Lifecycle?

Entity Lifecycle describes how Hibernate manages an Entity from the moment it is created until it is removed.

Every Entity always remains in one of these states.

```
Transient

↓

Persistent

↓

Detached

↓

Removed
```

---

# Why Should We Learn It?

Suppose

```java
Student student =
new Student();
```

Question

Is this object stored in Database?

❌ No

Is Hibernate managing it?

❌ No

Why?

Because it is in

```
Transient State
```

Understanding these states explains Hibernate's behavior.

---

# Complete Lifecycle

```
new Student()

↓

Transient

↓

persist()

↓

Persistent

↓

detach()

↓

Detached

↓

merge()

↓

Persistent

↓

remove()

↓

Removed
```

---

# 1️⃣ Transient State ⭐⭐⭐⭐⭐

A newly created Java Object.

Example

```java
Student student =
new Student();
```

Properties

✔ Exists only in JVM Memory

✔ No Database Record

✔ No Primary Key (usually)

✔ Hibernate doesn't track it

Visualization

```
Memory

↓

Student Object

↓

Database

❌ Nothing
```

---

# Transient Example

```java
Student student =
new Student();

student.setName("Vijay");
```

Only memory changed.

Database

↓

No Effect.

---

# Move to Persistent

Call

```java
entityManager.persist(student);
```

Now

Hibernate starts managing it.

---

# 2️⃣ Persistent State ⭐⭐⭐⭐⭐

Entity is now managed by Hibernate.

Example

```java
entityManager.persist(student);
```

Now

```
Persistence Context

↓

Contains Student
```

Properties

✔ Managed by Hibernate

✔ Tracked Automatically

✔ Dirty Checking Enabled

✔ Eligible for Database Synchronization

---

# Persistent Flow

```
Student

↓

persist()

↓

Persistence Context

↓

Flush

↓

Database
```

---

# Dirty Checking ⭐⭐⭐⭐⭐

Suppose

```java
Student student =
entityManager.find(Student.class,1L);

student.setName("Rahul");
```

No

```java
UPDATE
```

written by us.

Hibernate automatically detects

```
Old Value

↓

New Value
```

Difference Found

↓

Generate UPDATE SQL

Automatically.

---

# Dirty Checking Visualization

```
Student

↓

Name = Vijay

↓

Change

↓

Name = Rahul

↓

Hibernate Detects

↓

UPDATE Generated
```

---

# 3️⃣ Detached State ⭐⭐⭐⭐⭐

Detached means

Entity exists

but

Hibernate no longer manages it.

Example

```java
entityManager.detach(student);
```

Properties

✔ Object still exists

✔ Database row still exists

✔ Dirty Checking Disabled

✔ Changes are NOT automatically saved

---

# Detached Example

```java
entityManager.detach(student);

student.setName("Aman");
```

Database

↓

No Update

Because Hibernate is no longer tracking it.

---

# Detached Visualization

```
Persistence Context

↓

Student Removed

↓

Java Object Exists

↓

Database Unchanged
```

---

# Back to Persistent

Use

```java
entityManager.merge(student);
```

Now Hibernate manages it again.

---

# merge()

Example

```java
Student managed =
entityManager.merge(student);
```

Important

`merge()` returns the managed entity.

The original detached object remains detached.

```
Detached Object

↓

merge()

↓

Managed Copy

↓

Database Updated
```

---

# 4️⃣ Removed State ⭐⭐⭐⭐⭐

Entity is marked for deletion.

Example

```java
entityManager.remove(student);
```

Database delete usually happens on

```
Flush

or

Commit
```

Properties

✔ Managed

✔ Scheduled for Delete

✔ Deleted during Flush/Commit

---

# Removed Visualization

```
Student

↓

remove()

↓

DELETE SQL

↓

Database Row Deleted
```

---

# Entity Lifecycle Diagram

```
                new

                 │

                 ▼

          Transient

                 │

          persist()

                 │

                 ▼

          Persistent

        ↙          ↘

 detach()      remove()

    │              │

    ▼              ▼

Detached      Removed

    │

 merge()

    │

    ▼

Persistent
```

---

# Persistence Context ⭐⭐⭐⭐⭐

Persistence Context is a memory area where Hibernate stores all managed entities.

Think of it as

```
Identity Map
```

Every Entity loaded during a Session is stored here.

```
Database

↓

Persistence Context

↓

Java Objects
```

---

# Benefits

✔ No Duplicate Objects

✔ Dirty Checking

✔ First Level Cache

✔ Faster Access

---

# flush()

Flush synchronizes memory with database.

Example

```java
entityManager.flush();
```

Flush

✔ Executes SQL

❌ Does NOT Commit Transaction

Visualization

```
Memory

↓

Flush

↓

Database

↓

Commit Later
```

---

# refresh()

Reloads entity from database.

Example

```java
entityManager.refresh(student);
```

Suppose

Memory

```
Name = Rahul
```

Database

```
Name = Vijay
```

After refresh

```
Name = Vijay
```

Memory is overwritten with the latest database values.

---

# clear()

```java
entityManager.clear();
```

Removes

```
ALL Managed Entities
```

Persistence Context becomes empty.

Every entity becomes Detached.

---

# contains()

Checks whether an entity is managed.

```java
entityManager.contains(student);
```

Returns

```
true

or

false
```

---

# Entity Lifecycle vs SQL

| Lifecycle State | Database Action |
|-----------------|-----------------|
| Transient | No SQL |
| Persistent | INSERT / UPDATE (on flush/commit as needed) |
| Detached | No automatic SQL |
| Removed | DELETE (on flush/commit) |

---

# Real World Example

Online Shopping

Customer creates Cart

↓

Transient

Checkout

↓

Persistent

Session Timeout

↓

Detached

Admin Deletes Order

↓

Removed

---

# Best Practices

✔ Keep entities managed only as long as necessary.

✔ Use `@Transactional`.

✔ Understand Dirty Checking.

✔ Prefer `persist()` for new entities.

✔ Use `merge()` only for detached entities.

✔ Keep Persistence Context small.

---

# Common Mistakes

❌ Calling `persist()` on an existing detached entity.

❌ Forgetting that detached changes are not saved automatically.

❌ Assuming `flush()` commits the transaction.

❌ Keeping thousands of managed entities in one transaction.

❌ Ignoring Dirty Checking behavior.

---

# Interview Questions

### Q1. What are the four Entity States?

```
Transient

Persistent

Detached

Removed
```

---

### Q2. What is Transient State?

A newly created object not managed by Hibernate and not stored in the database.

---

### Q3. What is Persistent State?

A Hibernate-managed entity stored in the Persistence Context.

---

### Q4. What is Detached State?

An entity that exists but is no longer managed by Hibernate.

---

### Q5. What is Removed State?

An entity marked for deletion.

---

### Q6. What is Dirty Checking?

Hibernate automatically detects changes to managed entities and generates UPDATE statements during flush or commit.

---

### Q7. What is the difference between persist() and merge()?

| persist() | merge() |
|------------|---------|
| Used for new entities | Used for detached entities |
| Makes the same object managed | Returns a new managed instance |
| INSERT for new entity | Copies detached state into a managed entity |

---

### Q8. Does flush() commit the transaction?

No.

Flush sends SQL to the database.

Commit permanently saves the transaction.

---

### Q9. What is Persistence Context?

A memory area where Hibernate keeps track of managed entities.

---

# Visualization

```
                    Entity Lifecycle

           new Student()

                 │

                 ▼

             Transient

                 │

             persist()

                 ▼

            Persistent

        ┌────────┴────────┐

        ▼                 ▼

   detach()          remove()

        ▼                 ▼

    Detached         Removed

        │

     merge()

        ▼

    Persistent
```

---

# 📌 Summary

Entity Lifecycle

↓

Transient

↓

Persistent

↓

Detached

↓

Removed

↓

Persistence Context

↓

Dirty Checking

↓

flush()

↓

merge()

↓

Foundation of Hibernate