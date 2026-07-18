# 📚 Lecture 18 - Optimistic Locking

---

# 🎯 Why Do We Need Locking?

Suppose

Two users

Open

Same Bank Account.

```
Balance

1000
```

Both

Read

```
1000
```

User A

Withdraws

```
200
```

User B

Withdraws

```
300
```

Without Locking

Both

Update

Database.

Final Balance

```
700
```

Correct Balance

Should Be

```
500
```

This Problem is called

# Lost Update Problem ⭐⭐⭐⭐⭐

---

# Lost Update Visualization

```
Database

Balance = 1000

      │

      ▼

User A

Reads

1000

      │

      ▼

User B

Reads

1000

      │

      ▼

A Updates

800

      │

      ▼

B Updates

700

↓

A's Update Lost
```

---

# What is Optimistic Locking?

Optimistic Locking

Assumes

```
Conflicts

Are Rare
```

Instead of locking

Database Row,

Hibernate

Checks

Whether

Someone

Modified

The Row

Before

Saving.

---

# How Does It Work?

Hibernate

Adds

One Extra Column

```
version
```

Example

| id | balance | version |
|----|---------|---------|
|1|1000|1|

Every Update

Increments

Version.

---

# @Version ⭐⭐⭐⭐⭐

```java
@Version
private Integer version;
```

Package

```java
import jakarta.persistence.Version;
```

Hibernate

Manages

This Field

Automatically.

Never update it manually.

---

# Entity Example

```java
@Entity
public class Account {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private Double balance;

    @Version
    private Integer version;

}
```

---

# Step-by-Step Flow

Database

```
Balance = 1000

Version = 1
```

User A

Reads

```
1000

Version = 1
```

User B

Reads

```
1000

Version = 1
```

---

# User A Updates

Hibernate Executes

```sql
UPDATE accounts

SET balance=800,

version=2

WHERE id=1

AND version=1;
```

Rows Updated

```
1
```

Success.

---

# User B Updates

Hibernate Executes

```sql
UPDATE accounts

SET balance=700,

version=2

WHERE id=1

AND version=1;
```

Rows Updated

```
0
```

Because

Version

Already

Changed.

Hibernate Throws

```
OptimisticLockException
```

---

# Internal Working ⭐⭐⭐⭐⭐

```
Entity

↓

Read

↓

Version Stored

↓

User Changes Data

↓

UPDATE

WHERE version=oldVersion

↓

Success ?

     │

 Yes │ No

     ▼

Update

Throw Exception
```

---

# SQL Generated

Read

```sql
SELECT

id,

balance,

version

FROM accounts

WHERE id=1;
```

Update

```sql
UPDATE accounts

SET

balance=?,

version=?

WHERE

id=?

AND

version=?;
```

Notice

```
WHERE

version=?
```

This

Prevents

Lost Updates.

---

# What Happens on Success?

Version

Automatically

Increases.

```
1

↓

2

↓

3

↓

4
```

---

# What Happens on Failure?

Hibernate

Throws

```
OptimisticLockException
```

Spring

Usually Wraps It As

```
ObjectOptimisticLockingFailureException
```

---

# Retry Strategy ⭐⭐⭐⭐⭐

Never

Simply Ignore

The Exception.

Recommended Flow

```
Read Latest Data

↓

Apply Business Logic Again

↓

Retry Update
```

Many applications implement a limited retry mechanism (for example, 2–3 retries) depending on the business requirement.

---

# Banking Example

Balance

1000

User A

Withdraw

200

↓

Success

Balance

800

Version

2

User B

Withdraw

300

↓

Exception

↓

Reload

↓

Balance

800

↓

Withdraw

300

↓

Final

500

Correct.

---

# Inventory Example

Product

```
Stock = 10

Version = 5
```

Customer A

Buys

2

Customer B

Buys

3

Without Version

Stock

May Become Incorrect.

With Version

Only

One

Succeeds.

---

# Ticket Booking Example

Seat

```
A1

Version=1
```

Two Users

Book

Same Seat.

First

Succeeds.

Second

Gets

```
OptimisticLockException
```

---

# Where Should Optimistic Locking Be Used?

✔ Banking

✔ Wallet

✔ UPI

✔ Inventory

✔ Ticket Booking

✔ Flight Booking

✔ Payment Systems

✔ E-Commerce Stock

✔ Profile Updates

---

# Advantages

✔ Prevents Lost Updates

✔ No Database Row Lock

✔ High Scalability

✔ Better Performance

✔ Works Well When Conflicts Are Rare

---

# Disadvantages

❌ Update May Fail

❌ Retry Required

❌ Not Suitable For High-Conflict Data

---

# Optimistic vs No Locking

Without Lock

```
Lost Update

Possible
```

With Optimistic Lock

```
Conflict

Detected

Automatically
```

---

# Best Practices

✔ Always use `@Version` for frequently updated business entities.

✔ Let Hibernate manage the version field.

✔ Handle `OptimisticLockException`.

✔ Retry only when appropriate.

✔ Log concurrency failures for monitoring.

---

# Common Mistakes

❌ Updating the version field manually.

❌ Ignoring `OptimisticLockException`.

❌ Using optimistic locking where conflicts happen constantly.

❌ Assuming optimistic locking prevents all concurrency problems—it specifically detects conflicting updates.

---

# Interview Questions

### Q1. What is Optimistic Locking?

A concurrency control mechanism that detects conflicting updates using a version field.

---

### Q2. Why is `@Version` required?

Hibernate uses it to detect whether another transaction modified the entity.

---

### Q3. What problem does Optimistic Locking solve?

```
Lost Update Problem
```

---

### Q4. Does Optimistic Locking lock the database row?

```
No
```

It detects conflicts instead of locking rows.

---

### Q5. Which exception is thrown?

JPA

```
OptimisticLockException
```

Spring

```
ObjectOptimisticLockingFailureException
```

---

### Q6. Should the version field be updated manually?

```
No
```

Hibernate updates it automatically.

---

### Q7. When is Optimistic Locking a good choice?

When concurrent conflicts are expected to be infrequent.

---

# Visualization

```
Transaction A

Read

Version = 1

        │

        ▼

Transaction B

Read

Version = 1

        │

        ▼

A Updates

Version = 2

        │

        ▼

B Tries

Version = 1

        │

        ▼

OptimisticLockException
```

---

# 📌 Summary

```
Concurrent Users

↓

Lost Update

↓

@Version

↓

Version Check

↓

UPDATE ... WHERE version=?

↓

Conflict Detection

↓

OptimisticLockException

↓

Retry

↓

Safe Update
```