# 📚 Lecture 5 - SAVEPOINT

---

# 🎯 What is SAVEPOINT?

A SAVEPOINT creates a checkpoint inside a transaction.

Instead of rolling back the entire transaction,

you can rollback only up to a specific SAVEPOINT.

Think of it as

Game Save Point 🎮

If you lose,

you restart from the last checkpoint,

not from the beginning.

---

# Why SAVEPOINT?

Suppose

Customer places an order.

Steps

1. Create Order

2. Reserve Inventory

3. Apply Coupon

4. Generate Invoice

5. Payment

Suppose

Payment fails.

Should we remove

Order?

Inventory?

Coupon?

Not always.

Using SAVEPOINT,

we can rollback only the payment part.

---

# Basic Syntax

```sql
START TRANSACTION;

SAVEPOINT savepoint_name;

SQL Statements;

ROLLBACK TO SAVEPOINT savepoint_name;

COMMIT;
```

---

# Example

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

SAVEPOINT after_withdraw;

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;

ROLLBACK TO SAVEPOINT after_withdraw;

COMMIT;
```

Result

Withdrawal remains.

Deposit is undone.

---

# Transaction Flow

```
START TRANSACTION

↓

Query 1

↓

SAVEPOINT A

↓

Query 2

↓

SAVEPOINT B

↓

Query 3

↓

Error

↓

ROLLBACK TO SAVEPOINT B

↓

Continue Transaction

↓

COMMIT
```

---

# Multiple SAVEPOINTS

```sql
START TRANSACTION;

SAVEPOINT sp1;

UPDATE ...

SAVEPOINT sp2;

UPDATE ...

SAVEPOINT sp3;

UPDATE ...
```

You can rollback to

sp3

or

sp2

or

sp1.

---

# ROLLBACK TO SAVEPOINT

```sql
ROLLBACK TO SAVEPOINT sp2;
```

Only changes after

sp2

are removed.

Earlier changes remain.

---

# RELEASE SAVEPOINT

After a SAVEPOINT is no longer needed,

remove it.

```sql
RELEASE SAVEPOINT sp2;
```

Now

You cannot rollback to

sp2.

---

# Banking Example

Money Transfer

↓

Withdraw

↓

SAVEPOINT

↓

Deposit

↓

Notification Failed

↓

ROLLBACK TO SAVEPOINT

↓

Money Transfer remains.

Notification retried later.

---

# E-Commerce Example

Order Created

↓

SAVEPOINT

↓

Inventory Updated

↓

SAVEPOINT

↓

Coupon Applied

↓

SAVEPOINT

↓

Invoice Failed

↓

ROLLBACK TO Invoice SAVEPOINT

↓

Everything else remains.

---

# Flight Booking Example

Seat Reserved

↓

SAVEPOINT

↓

Meal Selected

↓

SAVEPOINT

↓

Insurance Failed

↓

Rollback only Insurance.

---

# Hospital Example

Patient Registered

↓

SAVEPOINT

↓

Room Allocated

↓

SAVEPOINT

↓

Insurance Verification Failed

↓

Rollback Room Allocation.

Patient registration remains.

---

# SAVEPOINT vs ROLLBACK

| SAVEPOINT | ROLLBACK |
|------------|----------|
| Creates Checkpoint | Cancels Transaction |
| Partial Undo | Complete Undo |
| Used Inside Transaction | Ends Transaction |
| Flexible | Simpler |

---

# Spring Boot

Spring Boot supports nested transaction behavior through propagation options such as:

```java
@Transactional
```

and

```java
Propagation.NESTED
```

The actual support depends on the database and transaction manager.

Conceptually,

Nested Transactions behave similarly to SAVEPOINTS.

---

# Advantages

✔ Partial Rollback

✔ Better Error Recovery

✔ Flexible Transactions

✔ Production Friendly

✔ Large Workflow Support

---

# Disadvantages

❌ Makes transaction logic more complex.

❌ Too many SAVEPOINTS reduce readability.

❌ Not useful for very small transactions.

---

# Best Practices

✔ Use meaningful SAVEPOINT names.

✔ Create SAVEPOINT only where recovery makes sense.

✔ Release unused SAVEPOINTS.

✔ Keep transactions short.

---

# Common Mistakes

❌ Forgetting SAVEPOINT names.

❌ Rolling back to the wrong SAVEPOINT.

❌ Creating unnecessary SAVEPOINTS.

❌ Assuming SAVEPOINT survives COMMIT.

---

# Interview Questions

Q1. What is SAVEPOINT?

A checkpoint inside a transaction.

---

Q2. Why use SAVEPOINT?

To rollback only part of a transaction.

---

Q3. Difference between ROLLBACK and ROLLBACK TO SAVEPOINT?

ROLLBACK

↓

Entire transaction cancelled.

ROLLBACK TO SAVEPOINT

↓

Only changes after the SAVEPOINT are cancelled.

---

Q4. What does RELEASE SAVEPOINT do?

Removes the SAVEPOINT.

---

Q5. Can you rollback after COMMIT?

No.

After COMMIT,

all SAVEPOINTS disappear.

---

# Complete Comparison

| Feature | SAVEPOINT | ROLLBACK |
|----------|-----------|----------|
| Partial Undo | ✅ | ❌ |
| Full Undo | ❌ | ✅ |
| Checkpoint | ✅ | ❌ |
| Ends Transaction | ❌ | ✅ |
| Enterprise Usage | High | High |

---

# Visualization

```
START TRANSACTION
        │
        ▼
 Update 1
        │
        ▼
 SAVEPOINT A
        │
        ▼
 Update 2
        │
        ▼
 SAVEPOINT B
        │
        ▼
 Update 3
        │
     Error ❌
        │
        ▼
ROLLBACK TO SAVEPOINT B
        │
        ▼
 Update 1 ✔

 Update 2 ✔

 Update 3 ❌
        │
        ▼
 COMMIT
```

---

# 📌 Summary

SAVEPOINT

↓

Checkpoint

↓

Partial Rollback

↓

ROLLBACK TO SAVEPOINT

↓

Continue Transaction

↓

RELEASE SAVEPOINT

↓

Better Error Recovery

↓

Enterprise Ready