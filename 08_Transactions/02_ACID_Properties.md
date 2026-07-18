# 📚 Lecture 2 - ACID Properties

---

# 🎯 What is ACID?

ACID is a set of four properties that guarantee reliable database transactions.

ACID stands for

A → Atomicity

C → Consistency

I → Isolation

D → Durability

Every successful transaction should satisfy all four properties.

---

# Why ACID is Needed?

Suppose

Vijay transfers ₹1000 to Rahul.

Steps

1. Deduct ₹1000 from Vijay

2. Add ₹1000 to Rahul

Without ACID

Power Failure

↓

Money deducted

↓

Money not deposited

↓

Bank loses money.

ACID prevents such situations.

---

# 1️⃣ Atomicity

Atomicity means

**Either all operations succeed or none of them succeed.**

No partial execution.

---

## Banking Example

Transaction

```
Withdraw ₹1000

↓

Deposit ₹1000
```

If deposit fails

↓

Withdraw also gets cancelled.

Everything rolls back.

---

## SQL Example

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;

COMMIT;
```

If second query fails

↓

```sql
ROLLBACK;
```

Everything is undone.

---

# 2️⃣ Consistency

Consistency means

The database should always move from one valid state to another valid state.

Database rules must never be violated.

---

## Example

Initial

```
A = 10000

B = 5000

Total = 15000
```

Transfer ₹1000

Final

```
A = 9000

B = 6000

Total = 15000
```

Total money remains the same.

Database stays consistent.

---

## Constraint Example

```sql
salary >= 0
```

This should never become

```text
salary = -500
```

Consistency protects business rules.

---

# 3️⃣ Isolation

Isolation means

Multiple transactions should not interfere with each other.

Each transaction behaves as if it is running alone.

---

## Example

Customer A

↓

Withdraw ₹500

Customer B

↓

Deposit ₹700

Both execute simultaneously.

Each transaction remains isolated.

No corrupted data.

---

## Visualization

```
Transaction A

↓

Database

↑

Transaction B
```

Both run safely.

---

# 4️⃣ Durability

Durability means

Once COMMIT is successful,

data is permanently stored.

Even if

Power Failure

Server Crash

Application Crash

Data remains safe.

---

## Example

```sql
COMMIT;
```

Immediately after

Electricity goes off.

Database restarts.

Committed data still exists.

---

# ACID Summary

Atomicity

↓

All or Nothing

----------------------

Consistency

↓

Valid State Always

----------------------

Isolation

↓

Transactions Don't Interfere

----------------------

Durability

↓

Committed Data Never Lost

---

# Real World Examples

## Banking

Atomicity

Withdraw + Deposit

----------------------

Consistency

Total Money Correct

----------------------

Isolation

Thousands of Transfers Together

----------------------

Durability

Committed Money Never Lost

---

## E-Commerce

Atomicity

Order + Payment + Inventory

----------------------

Consistency

Stock Never Negative

----------------------

Isolation

Multiple Customers Buying

----------------------

Durability

Placed Order Never Lost

---

## Hospital

Atomicity

Patient Registration + Billing

----------------------

Consistency

Correct Patient Records

----------------------

Isolation

Many Receptionists Working

----------------------

Durability

Medical Records Saved

---

# Spring Boot Example

```java
@Transactional
public void transferMoney(
        Long from,
        Long to,
        BigDecimal amount){

    withdraw(from, amount);

    deposit(to, amount);

}
```

If deposit fails,

Spring performs

```
ROLLBACK
```

Automatically.

If everything succeeds,

Spring performs

```
COMMIT
```

---

# Why ACID is Important?

✔ Prevents Data Corruption

✔ Prevents Partial Updates

✔ Handles Concurrent Users

✔ Guarantees Reliable Transactions

✔ Makes Applications Trustworthy

---

# Best Practices

✔ Keep transactions short.

✔ Commit only after validation.

✔ Rollback on exceptions.

✔ Enforce constraints.

✔ Avoid unnecessary locks.

---

# Common Mistakes

❌ Ignoring transaction failures.

❌ Long-running transactions.

❌ Forgetting exception handling.

❌ Assuming COMMIT happens automatically.

---

# Interview Questions

Q1. What is ACID?

A set of four properties that guarantee reliable database transactions.

---

Q2. Expand ACID.

Atomicity

Consistency

Isolation

Durability

---

Q3. Which property ensures "All or Nothing"?

Atomicity.

---

Q4. Which property prevents invalid database states?

Consistency.

---

Q5. Which property prevents concurrent transactions from interfering?

Isolation.

---

Q6. Which property guarantees committed data survives crashes?

Durability.

---

Q7. Which Spring Boot annotation supports ACID?

```java
@Transactional
```

---

# Complete Comparison

| Property | Meaning | Real Example |
|----------|---------|--------------|
| Atomicity | All or Nothing | Bank Transfer |
| Consistency | Valid Data | Balance Never Incorrect |
| Isolation | No Interference | Multiple Users |
| Durability | Permanent Save | Crash After COMMIT |

---

# Visualization

```
          START TRANSACTION
                   │
                   ▼
            Atomicity Check
                   │
                   ▼
          Consistency Check
                   │
                   ▼
       Isolation During Execution
                   │
                   ▼
               COMMIT
                   │
                   ▼
             Durability
                   │
                   ▼
          Data Permanently Saved
```

---

# 📌 Summary

ACID

↓

Atomicity

↓

All or Nothing

↓

Consistency

↓

Valid Database State

↓

Isolation

↓

Safe Concurrent Transactions

↓

Durability

↓

Committed Data Never Lost

↓

Reliable Database System

↓

Foundation of Spring Boot Transactions