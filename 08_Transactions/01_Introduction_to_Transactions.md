# 📚 Lecture 1 - Introduction to Transactions

---

# 🎯 What is a Transaction?

A Transaction is a group of one or more SQL statements that execute as a single unit of work.

Either

✔ All statements execute successfully.

OR

❌ None of them execute.

There is no partial execution.

---

# Real Life Example

Imagine

You transfer ₹1000

from

Account A

to

Account B

Steps

1. Deduct ₹1000 from A

2. Add ₹1000 to B

If power fails after Step 1

↓

Money deducted

But not added.

Bank loses consistency.

Transaction solves this.

Either

Both steps succeed.

OR

Both fail.

---

# Definition

Transaction

↓

Single Logical Unit

↓

Multiple SQL Statements

↓

Success

OR

Failure

Never Partial.

---

# Why Transactions?

Without Transaction

```
Account A = 5000

↓

Deduct 1000

↓

4000

↓

Power Failure

↓

Account B still 3000
```

Money Lost.

-------------------------

With Transaction

```
Deduct

↓

Add

↓

COMMIT

```

If failure occurs

↓

ROLLBACK

↓

Original Data Restored.

---

# Basic Transaction Syntax

```sql
START TRANSACTION;

SQL Statement 1;

SQL Statement 2;

COMMIT;
```

Example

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

---

# Transaction Lifecycle

```
START TRANSACTION

↓

Execute Queries

↓

Success?

↓

YES

↓

COMMIT

-------------------

NO

↓

ROLLBACK
```

---

# Example

Employee Bonus

```sql
START TRANSACTION;

UPDATE employee
SET salary = salary + 5000
WHERE id = 1;

UPDATE employee
SET salary = salary + 5000
WHERE id = 2;

COMMIT;
```

Both employees receive bonus together.

---

# Another Example

Online Shopping

Customer

↓

Places Order

↓

Reduce Inventory

↓

Create Order

↓

Generate Invoice

↓

Payment Success

↓

COMMIT

Any failure

↓

ROLLBACK

---

# Banking Example

Customer sends

₹5000

↓

Withdraw

↓

Deposit

↓

Update Transaction History

↓

COMMIT

Failure

↓

ROLLBACK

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

If any method throws an exception,

Spring automatically rolls back the transaction.

---

# Where Transactions are Used?

✔ Banking

✔ Payment Gateway

✔ ATM

✔ Wallet

✔ E-Commerce

✔ Inventory

✔ Flight Booking

✔ Railway Reservation

✔ Hospital Billing

✔ Payroll

---

# Advantages

✔ Data Consistency

✔ No Partial Updates

✔ Easy Error Recovery

✔ Reliable Applications

✔ Safe Concurrent Access

---

# Disadvantages

❌ Long Transactions reduce performance.

❌ Poor transaction design may cause locks.

❌ Large transactions increase rollback cost.

---

# Best Practices

✔ Keep transactions short.

✔ Commit as early as possible.

✔ Rollback on failures.

✔ Avoid user input inside transactions.

✔ Update only required rows.

---

# Common Mistakes

❌ Forgetting COMMIT.

❌ Never handling exceptions.

❌ Keeping transactions open for too long.

❌ Updating unnecessary rows.

---

# Interview Questions

Q1. What is a Transaction?

A group of SQL statements executed as one logical unit.

---

Q2. Why do we use Transactions?

To maintain data consistency.

---

Q3. Can a Transaction execute partially?

No.

Either everything succeeds or everything fails.

---

Q4. Name some applications where Transactions are necessary.

- Banking
- UPI
- Payment Gateway
- Inventory
- Booking Systems

---

Q5. Which SQL command starts a Transaction?

```sql
START TRANSACTION;
```

---

# Visualization

```
START TRANSACTION
        │
        ▼
 Execute Query 1
        │
        ▼
 Execute Query 2
        │
        ▼
 Any Error?
   ┌────┴────┐
   │         │
  NO        YES
   │         │
   ▼         ▼
COMMIT   ROLLBACK
   │         │
   ▼         ▼
 Data     Original
 Saved     Restored
```

---

# Comparison

| Without Transaction | With Transaction |
|---------------------|------------------|
| Partial Updates | All or Nothing |
| Data Corruption Possible | Data Safe |
| Manual Recovery | Automatic Rollback |
| Inconsistent State | Consistent State |

---

# 📌 Summary

Transaction

↓

Logical Unit

↓

Multiple SQL Statements

↓

START TRANSACTION

↓

Success

↓

COMMIT

↓

Failure

↓

ROLLBACK

↓

Data Consistency

↓

Production Ready