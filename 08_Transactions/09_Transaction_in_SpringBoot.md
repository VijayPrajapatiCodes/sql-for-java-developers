# 📚 Lecture 9 - Transactions in Spring Boot

---

# 🎯 Why Spring Boot Transactions?

Suppose

Customer clicks

"Place Order"

Spring Boot performs

↓

Save Order

↓

Reduce Stock

↓

Save Payment

↓

Create Invoice

↓

Send Notification

Suppose

Payment fails.

Should Order remain?

Should Inventory decrease?

❌ No.

Everything should rollback.

This is why Spring Boot provides

```

@Transactional

```

---

# What is @Transactional?

@Transactional tells Spring

"This method should execute inside a database transaction."

If everything succeeds

↓

COMMIT

If any error occurs

↓

ROLLBACK

Automatically.

---

# Basic Syntax

```java
@Service
public class PaymentService {

    @Transactional
    public void transferMoney() {

        withdraw();

        deposit();

    }

}
```

---

# Behind the Scenes

```
Client

↓

Controller

↓

Service

↓

@Transactional

↓

Transaction Manager

↓

Database

↓

COMMIT / ROLLBACK
```

Spring handles everything automatically.

---

# Example

Without Transaction

```java
public void transfer(){

    withdraw();

    deposit();

}
```

If

deposit()

fails,

Money is already deducted.

Problem.

---

With Transaction

```java
@Transactional
public void transfer(){

    withdraw();

    deposit();

}
```

If deposit fails,

Spring automatically

ROLLBACKS

withdraw also.

---

# Real Banking Example

```
Transfer ₹5000

↓

Withdraw

↓

Deposit

↓

Save History

↓

COMMIT
```

Any failure

↓

ROLLBACK

---

# Transaction Lifecycle

```
Method Starts

↓

Transaction Opens

↓

Business Logic

↓

Success?

↓

YES

↓

COMMIT

---------------

NO

↓

ROLLBACK

↓

Transaction Ends
```

---

# Transaction Manager

Spring Boot uses

PlatformTransactionManager

to manage transactions.

Developer writes

```java
@Transactional
```

Spring internally

Starts

↓

Commits

↓

Rollbacks

↓

Closes transaction.

---

# Transaction Propagation

Propagation decides

"What should happen if a transaction already exists?"

There are

7 propagation types.

---

## REQUIRED ⭐⭐⭐⭐⭐

Default propagation.

If transaction exists

↓

Join it.

If not

↓

Create new.

```java
@Transactional(
    propagation = Propagation.REQUIRED
)
```

Most commonly used.

---

## REQUIRES_NEW ⭐⭐⭐⭐⭐

Always starts a

new transaction.

Existing transaction

↓

Paused

↓

New Transaction Starts.

```java
@Transactional(
    propagation = Propagation.REQUIRES_NEW
)
```

Used for

Audit Logs

Payment Logs

Email Logs

---

## SUPPORTS

If transaction exists

↓

Join

Otherwise

↓

Execute without transaction.

---

## NOT_SUPPORTED

Existing transaction

↓

Suspended

↓

Method executes

without transaction.

---

## MANDATORY

Transaction

must already exist.

Otherwise

Exception.

---

## NEVER

Transaction

must NOT exist.

If exists

↓

Exception.

---

## NESTED

Creates

Nested Transaction.

Uses SAVEPOINT (when supported by the transaction manager and database).

---

# Propagation Comparison

| Propagation | Description |
|--------------|-------------|
| REQUIRED | Join or Create |
| REQUIRES_NEW | Always New |
| SUPPORTS | Optional |
| NOT_SUPPORTED | No Transaction |
| MANDATORY | Existing Required |
| NEVER | Transaction Not Allowed |
| NESTED | SAVEPOINT Based |

---

# Rollback Rules

Default

Spring rolls back

only on unchecked exceptions (`RuntimeException` and `Error`).

Checked exceptions do **not** trigger rollback by default.

---

Example

```java
@Transactional
public void payment(){

    throw new RuntimeException();

}
```

↓

Automatic Rollback.

---

Rollback for Checked Exception

```java
@Transactional(
    rollbackFor = Exception.class
)
```

Now

Checked exceptions

also rollback.

---

No Rollback

```java
@Transactional(
    noRollbackFor = IllegalArgumentException.class
)
```

Even if exception occurs,

transaction commits.

---

# Read Only Transactions

```java
@Transactional(
    readOnly = true
)
```

Used for

Search

Reports

Dashboard

Read APIs

May allow certain optimizations because no updates are expected.

---

# Isolation Level

```java
@Transactional(
    isolation = Isolation.READ_COMMITTED
)
```

Available

```
READ_UNCOMMITTED

READ_COMMITTED

REPEATABLE_READ

SERIALIZABLE
```

---

# Timeout

```java
@Transactional(
    timeout = 10
)
```

If transaction exceeds

10 seconds

↓

Rollback.

---

# Complete Example

```java
@Service
public class OrderService {

    @Transactional

    public void placeOrder(){

        saveOrder();

        reduceInventory();

        makePayment();

        generateInvoice();

    }

}
```

Failure

↓

Everything Rollback.

---

# Common Mistakes

## Calling @Transactional inside same class

```java
public void A(){

    B();

}

@Transactional

public void B(){

}
```

This often doesn't work as expected because Spring's proxy-based transaction management is bypassed during self-invocation.

---

Correct

Controller

↓

Service A

↓

Service B (@Transactional)

---

## Catching Exception

```java
try{

   ...

}catch(Exception e){

}
```

If you catch and suppress the exception,

Spring may think

Everything is fine.

↓

COMMIT.

If rollback is desired, rethrow the exception or mark the transaction for rollback.

---

## Private Method

```java
@Transactional

private void save(){

}
```

Usually ignored in Spring's proxy-based transaction management.

Use

public methods

for transaction boundaries.

---

# Best Practices

✔ Put @Transactional on Service Layer.

✔ Keep transactions short.

✔ Never include user input inside transactions.

✔ Use readOnly=true for read APIs.

✔ Retry deadlock failures.

✔ Don't use REQUIRES_NEW unnecessarily.

---

# Advantages

✔ Automatic Commit

✔ Automatic Rollback

✔ Cleaner Code

✔ Easy Transaction Management

✔ ACID Support

---

# Disadvantages

❌ Long Transactions reduce performance.

❌ Wrong propagation causes bugs.

❌ Self-invocation issue.

---

# Real World Architecture

```
Client

↓

Controller

↓

Service

↓

@Transactional

↓

Repository

↓

MySQL
```

---

# Interview Questions

Q1.

What does @Transactional do?

Executes the method inside a database transaction.

---

Q2.

Where should @Transactional be used?

Service Layer.

---

Q3.

Default Propagation?

REQUIRED.

---

Q4.

Default Isolation?

Spring uses the database's default isolation level unless you explicitly configure one. For MySQL InnoDB, that's typically REPEATABLE READ.

---

Q5.

Default Rollback Rule?

RuntimeException

and Error.

---

Q6.

Difference between

REQUIRED

and

REQUIRES_NEW?

REQUIRED

↓

Join Existing.

REQUIRES_NEW

↓

Always Create New.

---

Q7.

What is readOnly=true?

Optimized transaction for read operations.

---

Q8.

Can private methods use @Transactional?

Generally no, with Spring's default proxy-based transaction management.

---

# Visualization

```
              Client

                 │

                 ▼

            Controller

                 │

                 ▼

         @Transactional

                 │

                 ▼

              Service

                 │

                 ▼

            Repository

                 │

                 ▼

             MySQL

        Success │ Failure

          ▼           ▼

      COMMIT      ROLLBACK
```

---

# 📌 Summary

Spring Boot

↓

@Transactional

↓

Automatic Transaction

↓

COMMIT

↓

ROLLBACK

↓

Propagation

↓

Isolation

↓

Read Only

↓

Timeout

↓

Transaction Manager

↓

Enterprise Backend Development