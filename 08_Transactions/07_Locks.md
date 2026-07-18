# 📚 Lecture 7 - Database Locks

---

# 🎯 What is a Lock?

A Lock is a mechanism used by the database to control concurrent access to data.

It prevents multiple transactions from modifying the same data at the same time.

Without Locks

↓

Race Conditions

↓

Lost Updates

↓

Dirty Data

↓

Data Corruption

---

# Why Do We Need Locks?

Suppose

Account Balance

₹10000

Transaction A

Withdraw ₹4000

Transaction B

Withdraw ₹7000

Both read ₹10000 simultaneously.

Without Lock

```

Balance = 10000

↓

Transaction A → 6000

↓

Transaction B → 3000

↓

Final Balance = 3000 ❌

(Should have failed)

```

This is called

Lost Update Problem.

Locks solve this.

---

# Lock Lifecycle

```

Transaction Starts

↓

Database Locks Data

↓

Transaction Executes

↓

COMMIT / ROLLBACK

↓

Lock Released

```

---

# Types of Locks

There are mainly two types

1. Shared Lock (S Lock)

2. Exclusive Lock (X Lock)

---

# 1️⃣ Shared Lock (S Lock)

Shared Lock allows

✔ Reading

❌ Writing

Multiple transactions can read the same data simultaneously.

---

Example

Transaction A

```sql
SELECT *
FROM employee
WHERE id = 1
LOCK IN SHARE MODE;
```

Transaction B

```sql
SELECT *
FROM employee
WHERE id = 1
LOCK IN SHARE MODE;
```

Both can read.

No one can update until locks are released.

---

# Visualization

```

Employee Row

↓

Shared Lock

↓

Read A ✔

Read B ✔

Write ❌

```

---

# 2️⃣ Exclusive Lock (X Lock)

Exclusive Lock allows

✔ Read by owner

✔ Write by owner

❌ Others cannot read with locking intent or write until released (ordinary consistent reads in InnoDB may still see an older committed version via MVCC).

Only one transaction owns the lock.

---

Example

```sql
START TRANSACTION;

SELECT *
FROM accounts
WHERE id = 1
FOR UPDATE;
```

Now

Other transactions must wait before updating the same row.

---

# Visualization

```

Account Row

↓

Exclusive Lock

↓

Transaction A ✔

Transaction B Waits

```

---

# Row-Level Lock

Only one row is locked.

Example

```sql
SELECT *
FROM accounts
WHERE id = 10
FOR UPDATE;
```

Only

Row 10

is locked.

Other rows remain available.

---

# Table-Level Lock

Entire table becomes locked.

Example

```sql
LOCK TABLES accounts WRITE;
```

Now

No one else can access the table for conflicting operations until it is unlocked.

Unlock

```sql
UNLOCK TABLES;
```

---

# Row Lock vs Table Lock

| Feature | Row Lock | Table Lock |
|----------|----------|------------|
| Performance | High | Lower |
| Concurrency | High | Low |
| Memory Usage | Higher | Lower |
| Enterprise Usage | ✔ | Rare |

---

# Optimistic Locking

Assumes

Conflicts are rare.

No lock is held while reading.

Before update,

database checks

Version Number.

If version changed,

Update fails.

---

# Example

Employee

Version = 5

Transaction A

Reads Version 5

Transaction B

Updates

Version becomes 6

Transaction A tries update

↓

Fails

Version mismatch.

---

# Spring Boot Example

```java
@Entity
public class Product {

    @Id
    private Long id;

    @Version
    private Long version;

}
```

Hibernate automatically checks the version.

---

# Pessimistic Locking

Assumes

Conflicts are common.

Lock immediately.

Others must wait.

---

# Spring Boot Example

```java
@Lock(LockModeType.PESSIMISTIC_WRITE)
Optional<Account> findById(Long id);
```

Database immediately locks the row.

---

# Optimistic vs Pessimistic

| Feature | Optimistic | Pessimistic |
|----------|------------|-------------|
| Lock Immediately | ❌ | ✔ |
| Performance | Better | Lower |
| Conflicts | Rare | Frequent |
| Best For | Web Apps | Banking |

---

# MySQL InnoDB Locking

InnoDB supports

✔ Row-Level Locks

✔ Shared Locks

✔ Exclusive Locks

✔ Gap Locks

✔ Next-Key Locks

These help prevent concurrency problems under different isolation levels.

---

# Banking Example

Customer A

Withdraw ₹5000

↓

Exclusive Lock

↓

Customer B waits

↓

COMMIT

↓

Lock Released

↓

Customer B continues

---

# E-Commerce Example

Stock = 1

Customer A

Locks Product

↓

Buys Product

↓

COMMIT

↓

Customer B

Gets

Out of Stock

---

# Flight Booking Example

Seat A12

↓

Locked

↓

Payment

↓

COMMIT

↓

Seat Confirmed

No double booking.

---

# Advantages

✔ Prevents Lost Updates

✔ Prevents Data Corruption

✔ Safe Concurrent Access

✔ Maintains Consistency

---

# Disadvantages

❌ Waiting Time

❌ Deadlocks Possible

❌ Long Locks Reduce Performance

---

# Best Practices

✔ Keep transactions short.

✔ Lock only required rows.

✔ Prefer Row Locks.

✔ Release locks quickly using COMMIT or ROLLBACK.

✔ Use Optimistic Locking for web applications with low conflict.

---

# Common Mistakes

❌ Locking an entire table unnecessarily.

❌ Keeping transactions open for a long time.

❌ Ignoring deadlocks.

❌ Choosing Pessimistic Locking everywhere.

---

# Interview Questions

Q1. What is a database lock?

A mechanism that controls concurrent access to data.

---

Q2. Why are locks needed?

To prevent concurrent transactions from corrupting data.

---

Q3. Difference between Shared Lock and Exclusive Lock?

Shared Lock

↓

Read Only

Exclusive Lock

↓

Read + Write by the owning transaction.

---

Q4. Difference between Row Lock and Table Lock?

Row Lock

↓

Single row.

Table Lock

↓

Entire table.

---

Q5. What is Optimistic Locking?

Version-based concurrency control.

---

Q6. What is Pessimistic Locking?

Lock first,

then update.

---

Q7. Which is better for Banking?

Pessimistic Locking.

---

# Visualization

```

                    Database Lock

                          │

          ┌───────────────┴───────────────┐

          ▼                               ▼

     Shared Lock                    Exclusive Lock

          │                               │

     Read Only                     Read + Write

          │                               │

     Multiple Users                 Single Transaction

```

---

# 📌 Summary

Locks

↓

Concurrency Control

↓

Shared Lock

↓

Exclusive Lock

↓

Row Lock

↓

Table Lock

↓

Optimistic Locking

↓

Pessimistic Locking

↓

Safe Multi-User Systems

↓

Foundation of Enterprise Databases