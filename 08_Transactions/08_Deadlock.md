# 📚 Lecture 8 - Deadlock

---

# 🎯 What is Deadlock?

A Deadlock is a situation where two or more transactions permanently wait for each other to release resources.

As a result,

❌ No transaction can continue.

Database must detect the deadlock and terminate one transaction.

---

# Simple Definition

Deadlock

↓

Transaction A waits for Transaction B

AND

Transaction B waits for Transaction A

↓

Both Wait Forever

---

# Real Life Example

Imagine

Two friends

A and B

A has Bike Key 🔑

B has Helmet 🪖

A says

"I'll give key after you give helmet."

B says

"I'll give helmet after you give key."

Both keep waiting.

Nobody moves.

This is Deadlock.

---

# Banking Example

Transaction A

Locks Account A

↓

Needs Account B

----------------------

Transaction B

Locks Account B

↓

Needs Account A

Result

Both wait forever.

---

# Visualization

```

Transaction A

↓

Lock Account A

↓

Waiting for Account B

▲

│

Transaction B

↓

Lock Account B

↓

Waiting for Account A

```

Deadlock ❌

---

# SQL Example

Transaction A

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

-- Waiting

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;
```

Transaction B

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 500
WHERE id = 2;

-- Waiting

UPDATE accounts
SET balance = balance + 500
WHERE id = 1;
```

Both transactions lock different rows first.

Then

Both wait for each other.

Deadlock occurs.

---

# Four Necessary Conditions

Deadlock occurs only if all four conditions are true.

---

## 1️⃣ Mutual Exclusion

Only one transaction can own a resource.

Example

Row Lock.

---

## 2️⃣ Hold and Wait

Transaction already holds one lock

and waits for another.

---

## 3️⃣ No Preemption

Locks cannot be taken away forcibly.

Transaction releases them only after

COMMIT

or

ROLLBACK.

---

## 4️⃣ Circular Wait

Transaction A waits for B

↓

Transaction B waits for C

↓

Transaction C waits for A

Circle created.

Deadlock.

---

# Visualization

```

Transaction A

↓

Waiting for B

↓

Transaction B

↓

Waiting for C

↓

Transaction C

↓

Waiting for A

```

Circular Wait

↓

Deadlock

---

# How MySQL Handles Deadlock

MySQL InnoDB

✔ Detects Deadlock Automatically

↓

Chooses one transaction as

Victim

↓

ROLLBACK Victim

↓

Other transaction continues.

---

# Example Error

```
ERROR 1213 (40001):

Deadlock found

when trying to get lock;

try restarting transaction.
```

This is normal.

Applications should retry the transaction.

---

# Deadlock Prevention

## Rule 1

Always lock tables or rows

in the same order.

Example

Always

Account A

↓

Account B

Never

A → B

and

B → A

---

## Rule 2

Keep transactions short.

Long transactions increase deadlock chances.

---

## Rule 3

Lock only required rows.

Avoid unnecessary locking.

---

## Rule 4

Commit quickly.

Release locks as early as possible.

---

## Rule 5

Retry failed transactions.

Especially in Banking applications.

---

# Deadlock Detection

MySQL automatically detects deadlocks.

Useful command

```sql
SHOW ENGINE INNODB STATUS;
```

This displays information about the latest detected deadlock.

---

# Deadlock vs Starvation

| Deadlock | Starvation |
|-----------|------------|
| Transactions wait forever | One transaction waits for a very long time because others keep getting resources first |
| Circular Waiting | No Circular Waiting |
| Requires rollback | Usually solved by fair scheduling or priority policies |

---

# Banking Example

Customer A

↓

Transfer

↓

Locks Sender

↓

Needs Receiver

----------------------

Customer B

↓

Transfer

↓

Locks Receiver

↓

Needs Sender

↓

Deadlock

↓

Database Rolls Back One Transaction.

---

# E-Commerce Example

Customer A

↓

Updates Inventory

↓

Needs Order Table

----------------------

Customer B

↓

Updates Order Table

↓

Needs Inventory

↓

Deadlock

---

# Flight Booking Example

Transaction A

↓

Seat Lock

↓

Payment Record

----------------------

Transaction B

↓

Payment Record

↓

Seat Lock

↓

Deadlock

---

# Spring Boot Example

```java
@Transactional
public void transferMoney() {

    // Business Logic

}
```

If a deadlock occurs,

Spring may receive an exception such as `DeadlockLoserDataAccessException` (depending on the data access technology).

A common production approach is to retry the transaction.

Example

```java
@Retryable
@Transactional
public void transferMoney() {

    // Business Logic

}
```

---

# Advantages of Deadlock Detection

✔ Prevents permanent waiting

✔ Keeps database responsive

✔ Automatically resolves conflicts

---

# Disadvantages

❌ One transaction is rolled back.

❌ Retry logic is required.

❌ Can reduce performance under heavy contention.

---

# Best Practices

✔ Always lock resources in the same order.

✔ Keep transactions short.

✔ Avoid user interaction inside transactions.

✔ Retry deadlocked transactions.

✔ Monitor deadlocks in production.

---

# Common Mistakes

❌ Locking resources in different order.

❌ Long-running transactions.

❌ Ignoring retry logic.

❌ Locking entire tables unnecessarily.

---

# Interview Questions

Q1. What is Deadlock?

A situation where transactions wait for each other forever.

---

Q2. Why does Deadlock occur?

Because transactions hold locks while waiting for other locks.

---

Q3. Name the four deadlock conditions.

- Mutual Exclusion
- Hold and Wait
- No Preemption
- Circular Wait

---

Q4. How does MySQL handle deadlocks?

It detects them automatically,

rolls back one transaction,

and allows the other to continue.

---

Q5. How can Deadlocks be prevented?

- Lock resources in same order.
- Keep transactions short.
- Commit quickly.
- Retry failed transactions.

---

# Complete Comparison

| Feature | Deadlock | Normal Lock |
|----------|----------|-------------|
| Waiting | Forever (until DB intervenes) | Temporary |
| Progress | Stops | Continues later |
| Rollback Needed | Yes | Usually No |
| Automatic Detection | Yes (InnoDB) | Not Required |

---

# Visualization

```
          Transaction A
                │
         Lock Account A
                │
                ▼
       Waiting for Account B
                ▲
                │
                │
       Waiting for Account A
                │
         Lock Account B
                │
          Transaction B

                ▼
            DEADLOCK ❌
                │
                ▼
     MySQL Detects Deadlock
                │
                ▼
   Rollback One Transaction
                │
                ▼
 Other Transaction Continues ✔
```

---

# 📌 Summary

Deadlock

↓

Transactions Wait Forever

↓

Circular Waiting

↓

MySQL Detects Automatically

↓

Rollback One Transaction

↓

Retry Transaction

↓

Lock Resources in Same Order

↓

Keep Transactions Short

↓

Enterprise Database Best Practice