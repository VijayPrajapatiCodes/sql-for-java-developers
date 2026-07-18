# 📚 Lecture 4 - ROLLBACK

---

# 🎯 What is ROLLBACK?

ROLLBACK is a SQL command that cancels all changes made during the current transaction.

It restores the database to its previous consistent state.

Simply put,

ROLLBACK means

❌ Undo all uncommitted changes.

---

# Transaction Lifecycle

```
START TRANSACTION

↓

Execute SQL Statements

↓

Any Error?

↓

YES

↓

ROLLBACK

↓

Original Data Restored
```

---

# Real Life Example

Imagine

Vijay transfers ₹1000

to Rahul.

Steps

```
Withdraw ₹1000

↓

Deposit ₹1000
```

Suppose

Deposit fails because of

Server Crash

↓

ROLLBACK

↓

Money returns to Vijay.

No money is lost.

---

# Basic Syntax

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;

ROLLBACK;
```

All changes disappear.

---

# Before ROLLBACK

Accounts

|ID|Balance|
|--|--------|
|1|10000|
|2|5000|

Transaction

```sql
START TRANSACTION;

UPDATE accounts
SET balance=balance-1000
WHERE id=1;

UPDATE accounts
SET balance=balance+1000
WHERE id=2;
```

Temporary Result

|ID|Balance|
|--|--------|
|1|9000|
|2|6000|

Not yet permanent.

---

# Execute ROLLBACK

```sql
ROLLBACK;
```

Final Data

|ID|Balance|
|--|--------|
|1|10000|
|2|5000|

Everything restored.

---

# Error Scenario

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

-- Error occurs here

ROLLBACK;
```

Deduction also disappears.

---

# COMMIT vs ROLLBACK

Imagine

```
START TRANSACTION

↓

Update Data

↓

COMMIT
```

↓

Permanent

-----------------------

```
START TRANSACTION

↓

Update Data

↓

ROLLBACK
```

↓

Undo Everything

---

# Banking Example

Customer

↓

Withdraw

↓

Deposit

↓

Network Failure

↓

ROLLBACK

↓

Money Safe

---

# E-Commerce Example

Customer

↓

Payment Success

↓

Inventory Update Failed

↓

ROLLBACK

↓

Order Cancelled

↓

Payment Refunded

---

# Flight Booking Example

Reserve Seat

↓

Payment Failed

↓

ROLLBACK

↓

Seat Released

---

# Hospital Example

Create Bill

↓

Insurance Verification Failed

↓

ROLLBACK

↓

Bill Removed

---

# Spring Boot Example

```java
@Transactional
public void transferMoney(){

    withdraw();

    deposit();

    if(true){

        throw new RuntimeException();

    }

}
```

Spring automatically performs

```
ROLLBACK
```

because an exception occurred.

---

# Automatic Rollback

```
@Transactional

↓

Exception?

↓

YES

↓

ROLLBACK

↓

Database Restored
```

---

# Why is ROLLBACK Important?

✔ Prevents Partial Updates

✔ Maintains Consistency

✔ Protects Data

✔ Handles Errors Safely

✔ Makes Banking Systems Reliable

---

# Advantages

✔ Data Recovery

✔ Easy Error Handling

✔ Prevents Data Corruption

✔ Maintains ACID

---

# Disadvantages

❌ Large transactions take longer to roll back.

❌ Holding locks for too long can affect performance.

---

# Best Practices

✔ Rollback immediately after failure.

✔ Catch exceptions properly.

✔ Keep transactions short.

✔ Validate before COMMIT.

---

# Common Mistakes

❌ Forgetting ROLLBACK after an exception.

❌ Assuming COMMIT can be rolled back.

❌ Long-running failed transactions.

❌ Ignoring database errors.

---

# Interview Questions

Q1. What is ROLLBACK?

ROLLBACK cancels all uncommitted changes.

---

Q2. Can ROLLBACK undo COMMIT?

No.

Once COMMIT happens,

changes become permanent.

---

Q3. When should ROLLBACK be used?

Whenever a transaction fails.

---

Q4. What happens after ROLLBACK?

Database returns to its previous consistent state.

---

Q5. Does Spring Boot automatically perform ROLLBACK?

Yes,

when a transaction throws an exception (by default for unchecked exceptions).

---

# COMMIT vs ROLLBACK

| COMMIT | ROLLBACK |
|----------|-----------|
| Saves Changes | Cancels Changes |
| Permanent | Restores Previous State |
| Success | Failure |
| Ends Transaction | Ends Transaction |

---

# Visualization

```
          START TRANSACTION
                  │
                  ▼
           Execute Queries
                  │
          ┌───────┴────────┐
          │                │
          ▼                ▼
      No Error          Error
          │                │
          ▼                ▼
       COMMIT         ROLLBACK
          │                │
          ▼                ▼
 Permanent Data      Original Data
```

---

# 📌 Summary

ROLLBACK

↓

Undo Changes

↓

Restores Original Data

↓

Used During Failure

↓

Cannot Undo COMMIT

↓

Maintains ACID

↓

Reliable Transactions

↓

Production Ready