# 📚 Lecture 11 - Transactions in JDBC

---

# 🎯 What is a Transaction?

A Transaction is a group of one or more SQL statements that are executed as a single unit of work.

Either

✔ All SQL statements succeed

OR

✔ All SQL statements fail

There is no partial execution.

This is called

```
All or Nothing
```

---

# Why Transactions?

Suppose

Vijay transfers

```
₹1000

↓

Rahul
```

Two SQL statements are required.

```sql
UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;
```

Imagine

Money is deducted from Vijay

But

Rahul never receives it.

❌ Money Lost.

This should never happen.

Transactions solve this problem.

---

# Transaction Flow

```
Start Transaction

↓

Execute SQL

↓

Execute SQL

↓

Everything Successful?

↓

YES → COMMIT

NO → ROLLBACK
```

---

# Auto Commit

By default

```
Auto Commit = true
```

Meaning

Every SQL statement is automatically committed.

Example

```java
INSERT ...

↓

Immediately Saved
```

---

# Disable Auto Commit

```java
connection.setAutoCommit(false);
```

Now,

Java controls when changes are saved.

---

# Manual Commit

```java
connection.commit();
```

All pending SQL statements are permanently saved.

---

# Rollback

Suppose

One SQL statement fails.

```java
connection.rollback();
```

All previous changes are undone.

Database returns to its previous state.

---

# Money Transfer Example

```
Account A

₹5000

↓

Transfer ₹1000

↓

Account B
```

SQL

```sql
UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;
```

Java

```java
connection.setAutoCommit(false);

...

connection.commit();
```

If anything fails

```java
connection.rollback();
```

---

# Savepoint

Savepoint creates a checkpoint inside a transaction.

```java
Savepoint sp =
connection.setSavepoint();
```

Rollback to savepoint

```java
connection.rollback(sp);
```

---

# Release Savepoint

```java
connection.releaseSavepoint(sp);
```

---

# Transaction Lifecycle

```
Connection

↓

setAutoCommit(false)

↓

Execute SQL

↓

Execute SQL

↓

commit()

↓

Close Connection
```

If Error

```
Connection

↓

setAutoCommit(false)

↓

Execute SQL

↓

Exception

↓

rollback()

↓

Close Connection
```

---

# Complete Example

```java
Connection con =
DriverManager.getConnection(url,user,password);

try{

    con.setAutoCommit(false);

    ...

    con.commit();

}catch(Exception e){

    con.rollback();

}
```

---

# Banking Example

Withdraw

↓

Update Sender Balance

↓

Deposit

↓

Update Receiver Balance

↓

Commit

Everything Successful.

If

Deposit fails

↓

Rollback

Sender Balance Restored.

---

# E-Commerce Example

Place Order

↓

Insert Order

↓

Reduce Stock

↓

Generate Invoice

↓

Commit

If Stock Update Fails

↓

Rollback Entire Order.

---

# ATM Example

Insert Transaction

↓

Update Balance

↓

Print Receipt

↓

Commit

If Printer Error should not affect balance.

(Usually receipt printing happens after successful commit.)

---

# Internal Working

```
Java

↓

Connection

↓

Auto Commit OFF

↓

SQL 1

↓

SQL 2

↓

SQL 3

↓

Commit

↓

Database
```

---

# Best Practices

✔ Disable Auto Commit for multiple related SQL statements.

✔ Always use try-catch.

✔ Rollback inside catch block.

✔ Close Connection in finally block or use try-with-resources.

✔ Keep transactions short.

---

# Common Mistakes

❌ Forgetting commit().

❌ Forgetting rollback().

❌ Keeping transaction open for too long.

❌ Mixing unrelated operations in one transaction.

---

# Interview Questions

### Q1. Why do we disable Auto Commit?

To execute multiple SQL statements as a single transaction.

---

### Q2. What is commit()?

It permanently saves all changes made during the transaction.

---

### Q3. What is rollback()?

It undoes all uncommitted changes.

---

### Q4. What is Savepoint?

A checkpoint inside a transaction to allow partial rollback.

---

### Q5. Why are Transactions important?

They ensure data consistency and prevent partial updates.

---

### Q6. What happens if commit() is never called after Auto Commit is disabled?

The changes remain uncommitted and are typically rolled back when the connection closes, depending on the database and driver behavior.

---

### Q7. Can rollback() be called after commit()?

No.

Once committed,

Changes become permanent.

---

# Visualization

```
Java Application

↓

Connection

↓

setAutoCommit(false)

↓

Debit Account

↓

Credit Account

↓

commit()

↓

Database Updated
```

If Error

```
Java

↓

Debit

↓

Credit Failed

↓

rollback()

↓

Database Restored
```

---

# 📌 Summary

Transactions

↓

Auto Commit

↓

setAutoCommit(false)

↓

commit()

↓

rollback()

↓

Savepoint

↓

All or Nothing

↓

Foundation of Secure Banking Systems