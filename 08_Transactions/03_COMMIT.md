# 📚 Lecture 3 - COMMIT

---

# 🎯 What is COMMIT?

COMMIT is a SQL command that permanently saves all changes made during a transaction.

Once COMMIT is executed,

the transaction ends,

and changes become permanent.

---

# Transaction Lifecycle

```

START TRANSACTION

↓

Execute SQL Statements

↓

COMMIT

↓

Changes Saved Permanently

```

---

# Real Life Example

Suppose

Vijay transfers ₹1000 to Rahul.

```

START TRANSACTION

↓

Deduct ₹1000

↓

Add ₹1000

↓

COMMIT

```

Now

Both account balances are permanently updated.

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

COMMIT;
```

---

# What Happens After COMMIT?

Suppose

Before

|ID|Balance|
|--|--------|
|1|10000|
|2|5000|

Transaction

```
START TRANSACTION;

UPDATE accounts
SET balance=balance-1000
WHERE id=1;

UPDATE accounts
SET balance=balance+1000
WHERE id=2;

COMMIT;
```

After COMMIT

|ID|Balance|
|--|--------|
|1|9000|
|2|6000|

Data is now permanent.

---

# Without COMMIT

```
START TRANSACTION;

UPDATE employee
SET salary=70000
WHERE id=1;
```

Close MySQL

↓

Transaction ends without COMMIT

↓

Changes are rolled back.

Nothing is saved.

---

# Auto Commit

By default,

MySQL enables

```
AUTOCOMMIT = ON
```

Every SQL statement is automatically committed.

Example

```sql
UPDATE employee
SET salary=70000
WHERE id=1;
```

Immediately saved.

No need for COMMIT.

---

# Check Auto Commit

```sql
SELECT @@autocommit;
```

Output

```
1
```

Means

Auto Commit Enabled.

---

# Disable Auto Commit

```sql
SET autocommit = 0;
```

Now

Nothing is saved automatically.

Manual COMMIT required.

---

# Manual Commit

```sql
SET autocommit=0;

START TRANSACTION;

UPDATE employee
SET salary=80000
WHERE id=1;

COMMIT;
```

Now data is saved.

---

# Multiple Queries

One Transaction

```sql
START TRANSACTION;

UPDATE inventory
SET quantity=quantity-1
WHERE id=10;

INSERT INTO orders
VALUES(...);

INSERT INTO payment
VALUES(...);

COMMIT;
```

All three statements become permanent together.

---

# Banking Example

Customer

↓

Withdraw

↓

Deposit

↓

Update Transaction History

↓

COMMIT

Everything saved.

---

# E-Commerce Example

Customer places order

↓

Reduce stock

↓

Create Order

↓

Payment Success

↓

COMMIT

Order completed.

---

# Spring Boot Example

```java
@Transactional
public void placeOrder(){

    saveOrder();

    reduceInventory();

    savePayment();

}
```

If all methods execute successfully,

Spring performs COMMIT automatically.

---

# Advantages

✔ Permanent Data Storage

✔ Reliable Transactions

✔ Maintains Consistency

✔ Ends Transaction Successfully

---

# Disadvantages

❌ Wrong COMMIT saves wrong data permanently.

❌ Cannot undo using ROLLBACK after COMMIT.

---

# COMMIT vs ROLLBACK

| COMMIT | ROLLBACK |
|----------|-----------|
| Saves Changes | Cancels Changes |
| Permanent | Temporary Changes Removed |
| Success | Failure |

---

# Best Practices

✔ Validate data before COMMIT.

✔ Keep transactions short.

✔ Commit only after all operations succeed.

✔ Handle exceptions properly.

---

# Common Mistakes

❌ Forgetting COMMIT.

❌ Committing incomplete work.

❌ Assuming COMMIT can be undone.

❌ Long-running transactions before COMMIT.

---

# Interview Questions

Q1. What is COMMIT?

It permanently saves all changes made during a transaction.

---

Q2. Can COMMIT be undone?

No.

Once committed,

changes become permanent.

---

Q3. What happens if COMMIT is not executed?

Changes are not permanently saved.

---

Q4. What is Auto Commit?

Each SQL statement is committed automatically.

---

Q5. How do you disable Auto Commit?

```sql
SET autocommit = 0;
```

---

Q6. Which Spring Boot annotation manages COMMIT automatically?

```java
@Transactional
```

---

# Complete Comparison

| Feature | Auto Commit | Manual Commit |
|----------|-------------|---------------|
| COMMIT Needed | ❌ | ✅ |
| Transaction Control | Low | High |
| Production Usage | Rare | Common |
| Banking Systems | ❌ | ✅ |
| Spring Boot | Uses Manual Transactions | ✅ |

---

# Visualization

```

START TRANSACTION
│
▼
Query 1
│
▼
Query 2
│
▼
Query 3
│
▼
COMMIT
│
▼
Changes Permanently Saved

```

---

# 📌 Summary

COMMIT

↓

Permanently Saves Data

↓

Ends Transaction

↓

Cannot be Rolled Back

↓

Auto Commit

↓

Automatic Save

↓

Manual Commit

↓

Production Systems

↓

Reliable Transactions