 # 📚 Lecture 6 - Isolation Levels

---

# 🎯 What is Isolation?

Isolation is one of the ACID properties.

It ensures that multiple transactions executing at the same time do not interfere with each other.

Every transaction should behave as if it is running alone.

---

# Why Isolation is Needed?

Imagine

ATM A

and

ATM B

are accessing the same bank account simultaneously.

Current Balance

₹10000

ATM A

Withdraw ₹4000

ATM B

Withdraw ₹7000

If both transactions read the balance at the same time,

both may think ₹10000 is available.

Result

```
10000

↓

ATM A Withdraw 4000

↓

6000

↓

ATM B Withdraw 7000

↓

-1000 ❌
```

This is called a concurrency problem.

Isolation prevents such problems.

---

# Transaction Example

Transaction A

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;
```

Transaction B

```sql
SELECT balance
FROM accounts
WHERE id = 1;
```

Question

Should Transaction B see the updated balance immediately?

Isolation Level decides this.

---

# Concurrency Problems

There are three major problems.

1. Dirty Read

2. Non-Repeatable Read

3. Phantom Read

---

# 1️⃣ Dirty Read

Dirty Read happens when

Transaction B reads data

that Transaction A has modified

but not yet COMMITTED.

Example

Transaction A

```sql
START TRANSACTION;

UPDATE accounts
SET balance = 5000
WHERE id = 1;
```

(No COMMIT yet)

Transaction B

```sql
SELECT balance
FROM accounts;
```

B reads

5000

Now

Transaction A executes

```sql
ROLLBACK;
```

Actual balance returns to

10000

Transaction B saw invalid data.

This is called

Dirty Read.

---

# Visualization

```
Transaction A

Update

↓

Balance = 5000

↓

No COMMIT

↓

Transaction B Reads

↓

5000 ❌

↓

ROLLBACK

↓

Actual = 10000
```

---

# 2️⃣ Non-Repeatable Read

A row changes between two reads.

Transaction A

```sql
SELECT salary
FROM employee
WHERE id = 1;
```

Result

```
50000
```

Transaction B

```sql
UPDATE employee
SET salary = 60000
WHERE id = 1;

COMMIT;
```

Transaction A again

```sql
SELECT salary
FROM employee
WHERE id = 1;
```

Result

```
60000
```

Same query

Different result.

Non-Repeatable Read.

---

# Visualization

```
Read Salary

↓

50000

↓

Another Transaction Updates

↓

60000

↓

Read Again

↓

60000 ❌
```

---

# 3️⃣ Phantom Read

Occurs when

rows are added or deleted.

Transaction A

```sql
SELECT *
FROM employee
WHERE department='IT';
```

Result

10 Rows

Transaction B

```sql
INSERT INTO employee
VALUES(...,'IT');
COMMIT;
```

Transaction A again

```sql
SELECT *
FROM employee
WHERE department='IT';
```

Result

11 Rows

New row appears like a phantom.

---

# Visualization

```
First Query

↓

10 Employees

↓

Another Transaction Inserts

↓

Second Query

↓

11 Employees 👻
```

---

# Isolation Levels

SQL defines four standard isolation levels.

```
Read Uncommitted

↓

Read Committed

↓

Repeatable Read

↓

Serializable
```

As we move downward

✔ More Safety

❌ Less Performance

---

# 1️⃣ Read Uncommitted

Lowest isolation.

Allows

✔ Dirty Read

✔ Non-Repeatable Read

✔ Phantom Read

Fastest

Least Safe.

---

# 2️⃣ Read Committed

Prevents

❌ Dirty Read

Allows

✔ Non-Repeatable Read

✔ Phantom Read

Used by

Oracle

SQL Server (default with snapshot variations)

---

# 3️⃣ Repeatable Read

Prevents

❌ Dirty Read

❌ Non-Repeatable Read

Allows

✔ Phantom Read (according to SQL standard)

**Note:** MySQL InnoDB's implementation uses MVCC and next-key locking, so many phantom-read scenarios are also prevented, making its behavior stronger than the SQL standard in many cases.

MySQL Default.

---

# 4️⃣ Serializable

Highest Isolation.

Prevents

❌ Dirty Read

❌ Non-Repeatable Read

❌ Phantom Read

Safest

Slowest.

Transactions execute almost like one after another.

---

# Comparison Table

| Isolation Level | Dirty Read | Non-Repeatable Read | Phantom Read |
|-----------------|------------|---------------------|---------------|
| Read Uncommitted | ✅ | ✅ | ✅ |
| Read Committed | ❌ | ✅ | ✅ |
| Repeatable Read | ❌ | ❌ | ✅* |
| Serializable | ❌ | ❌ | ❌ |

*Standard SQL allows phantom reads at Repeatable Read. MySQL InnoDB often prevents many phantom scenarios using its implementation.

---

# MySQL Default Isolation

```sql
REPEATABLE READ
```

Check Current Isolation

```sql
SELECT @@transaction_isolation;
```

Example Output

```
REPEATABLE-READ
```

---

# Change Isolation Level

For the next transaction

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

For the current session

```sql
SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
```

---

# Banking Example

Money Transfer

↓

Two ATMs

↓

Same Account

↓

Isolation ensures

Only one transaction updates safely.

---

# E-Commerce Example

Product Stock

1 Item Left

Two Customers Buy Together

Without Isolation

Both Orders Succeed ❌

With Proper Isolation

One Order Succeeds

One Fails Gracefully.

---

# Spring Boot Example

```java
@Transactional(
    isolation = Isolation.REPEATABLE_READ
)
public void transferMoney() {

    // Business Logic

}
```

Other options

```java
Isolation.READ_UNCOMMITTED

Isolation.READ_COMMITTED

Isolation.REPEATABLE_READ

Isolation.SERIALIZABLE
```

---

# Advantages

✔ Prevents data corruption.

✔ Safe concurrent access.

✔ Reliable transactions.

✔ Better consistency.

---

# Disadvantages

❌ Higher isolation reduces performance.

❌ Serializable can reduce concurrency.

❌ More locking may increase wait time.

---

# Best Practices

✔ Use MySQL default (REPEATABLE READ) unless you have a specific reason to change it.

✔ Use SERIALIZABLE only for highly critical business operations.

✔ Keep transactions short.

✔ Test concurrent scenarios in production-like environments.

---

# Common Mistakes

❌ Always choosing SERIALIZABLE.

❌ Ignoring concurrency issues.

❌ Using READ UNCOMMITTED in banking applications.

❌ Long-running transactions.

---

# Interview Questions

Q1. What is Isolation?

Isolation ensures transactions do not interfere with each other.

---

Q2. Name the four isolation levels.

- Read Uncommitted
- Read Committed
- Repeatable Read
- Serializable

---

Q3. What is Dirty Read?

Reading uncommitted data.

---

Q4. What is Non-Repeatable Read?

Reading the same row twice and getting different values.

---

Q5. What is Phantom Read?

Reading the same query twice and getting extra or missing rows.

---

Q6. Which isolation level is the safest?

Serializable.

---

Q7. What is the default isolation level in MySQL?

Repeatable Read.

---

# Visualization

```
                 Isolation Levels

        Fast ⚡                     Safe 🛡️

Read Uncommitted
        │
        ▼
Read Committed
        │
        ▼
Repeatable Read
        │
        ▼
Serializable

Performance ↓
Safety ↑
```

---

# 📌 Summary

Isolation

↓

Concurrency Control

↓

Dirty Read

↓

Non-Repeatable Read

↓

Phantom Read

↓

Read Uncommitted

↓

Read Committed

↓

Repeatable Read (MySQL Default)

↓

Serializable

↓

Safe Multi-User Database Systems