# 📚 Lecture 19 - Pessimistic Locking

---

# 🎯 What is Pessimistic Locking?

Pessimistic Locking means

```
Lock First

↓

Then

Update
```

Unlike

```
Optimistic Locking

↓

Check Later
```

Pessimistic Locking

Locks

Database Row

Immediately.

---

# Why Pessimistic Locking?

Suppose

Only

```
1 Seat
```

Available.

Two Users

Book

Same Seat.

If

No Lock

↓

Duplicate Booking

Possible.

With

Pessimistic Lock

↓

Only One User

Can Update.

---

# Real World Examples

✔ Railway Reservation

✔ Flight Booking

✔ Movie Ticket

✔ Hotel Booking

✔ ATM Withdrawal

✔ Payment Gateway

✔ Wallet Transfer

✔ Stock Trading

---

# Internal Working

```
Transaction A

↓

Reads Row

↓

Locks Row

↓

Transaction B

↓

Waits

↓

A Commits

↓

Lock Released

↓

B Continues
```

---

# Database Lock

Suppose

```
Account

Balance = 1000
```

Transaction A

Locks

Account.

Transaction B

Cannot

Modify

Until

A

Finishes.

---

# Lock Modes

JPA Provides

```
PESSIMISTIC_READ

PESSIMISTIC_WRITE

PESSIMISTIC_FORCE_INCREMENT
```

---

# PESSIMISTIC_READ ⭐⭐⭐⭐

Allows

Reading

But

Prevents

Conflicting Writes

Depending on the database implementation.

Example

```java
@Lock(
LockModeType.PESSIMISTIC_READ
)
```

---

# PESSIMISTIC_WRITE ⭐⭐⭐⭐⭐

Most Important.

Locks

Row

For

Reading/Updating

By Other Transactions

Until

Current Transaction

Ends.

Example

```java
@Lock(
LockModeType.PESSIMISTIC_WRITE
)
```

---

# Repository Example

```java
@Repository
public interface AccountRepository
extends JpaRepository<Account,Long>{

@Lock(
LockModeType.PESSIMISTIC_WRITE
)

@Query("""

SELECT a

FROM Account a

WHERE a.id=:id

""")

Account findAccountForUpdate(

Long id

);

}
```

---

# Service Example

```java
@Service

@Transactional

public class AccountService{

public void withdraw(

Long id,

double amount

){

Account account=

repository

.findAccountForUpdate(id);

account.setBalance(

account.getBalance()

-

amount

);

}

}
```

Transaction

Ends

↓

Lock

Released.

---

# Generated SQL

Conceptually

Hibernate

Generates

```sql
SELECT *

FROM accounts

WHERE id=1

FOR UPDATE;
```

`FOR UPDATE` (or the equivalent locking syntax) depends on the database dialect.

This

Locks

The Row.

---

# Visualization

```
Transaction A

↓

SELECT ... FOR UPDATE

↓

Row Locked

↓

Transaction B

↓

Waiting

↓

Commit

↓

Lock Released

↓

Transaction B Starts
```

---

# PESSIMISTIC_FORCE_INCREMENT

Combination

Of

```
Row Lock

+

Version Increment
```

Requires

```
@Version
```

Useful

When

Using

Optimistic Locking

And

Want

Version

Increment

Even

Without

Changing

Entity Fields.

---

# Lock Timeout

Suppose

Transaction A

Locks Row

10 Minutes.

Should

Transaction B

Wait Forever?

```
No.
```

JPA

Supports

Timeout.

Example

```java
@QueryHints({
@QueryHint(
name="jakarta.persistence.lock.timeout",
value="5000"
)
})
```

Meaning

```
Wait

5 Seconds
```

If Lock

Not Available

↓

Exception.

The exact behavior depends on the database and JPA provider.

---

# Deadlock ⭐⭐⭐⭐⭐

Most Dangerous.

Example

Transaction A

Locks

Account 1

Needs

Account 2.

Transaction B

Locks

Account 2

Needs

Account 1.

Result

```
A Waiting

↓

B Waiting

↓

Nobody Moves
```

Called

```
Deadlock
```

---

# Deadlock Visualization

```
Transaction A

↓

Lock Account1

↓

Needs Account2

------------

Transaction B

↓

Lock Account2

↓

Needs Account1

↓

Deadlock
```

Database

Usually

Detects

Deadlock

And

Aborts

One Transaction.

Spring often throws a data access exception such as `DeadlockLoserDataAccessException` (depending on the database and Spring version).

---

# Avoid Deadlock

✔ Lock Resources

In

Same Order.

✔ Keep Transactions

Short.

✔ Commit

Quickly.

✔ Avoid

Long Running

Transactions.

✔ Retry

When Appropriate.

---

# Optimistic vs Pessimistic ⭐⭐⭐⭐⭐

| Optimistic | Pessimistic |
|------------|-------------|
| No Lock | Locks Row |
| Detects Conflict | Prevents Conflict |
| Better Performance | More Waiting |
| Retry Required | Blocking Possible |
| Best for Read-Heavy Systems | Best for High-Conflict Writes |

---

# Banking Example

Account

Balance

1000

Transaction A

Locks

Account.

Transaction B

Waits.

A

Withdraws

200

↓

Commit

↓

Balance

800

↓

B

Starts

Now

Correct.

---

# Ticket Booking Example

Seat

A1

Available.

User A

Locks

Seat.

User B

Cannot

Book.

User A

Confirms

↓

Commit

↓

Seat

Booked.

No

Duplicate Booking.

---

# Advantages

✔ Prevents Conflicting Updates.

✔ Safe For Critical Transactions.

✔ No Lost Update.

✔ Good For Banking.

---

# Disadvantages

❌ Waiting.

❌ Blocking.

❌ Deadlocks.

❌ Lower Throughput.

---

# Best Practices

✔ Use only for critical business operations.

✔ Keep transactions as short as possible.

✔ Always handle lock timeout exceptions.

✔ Lock rows in a consistent order.

✔ Monitor deadlocks in production.

---

# Common Mistakes

❌ Using Pessimistic Locking everywhere.

❌ Long transactions.

❌ Ignoring deadlocks.

❌ Forgetting @Transactional.

❌ Locking unnecessary rows.

---

# Interview Questions

### Q1. What is Pessimistic Locking?

A concurrency mechanism that locks database rows before updating them.

---

### Q2. Difference between Optimistic and Pessimistic Locking?

Optimistic

↓

Checks

Later.

Pessimistic

↓

Locks

Immediately.

---

### Q3. What SQL does Hibernate generate?

Conceptually

```sql
SELECT ...

FOR UPDATE
```

---

### Q4. What is PESSIMISTIC_WRITE?

Locks the selected row so conflicting updates by other transactions must wait.

---

### Q5. What is Deadlock?

Two or more transactions waiting on each other forever until the database resolves the situation.

---

### Q6. How do you avoid Deadlocks?

Lock resources in a fixed order and keep transactions short.

---

### Q7. What is Lock Timeout?

Maximum wait time for acquiring a lock before an exception is thrown.

---

### Q8. When should Pessimistic Locking be used?

When concurrent write conflicts are expected to be frequent and correctness is more important than throughput.

---

# Visualization

```
Transaction A

        │

SELECT ... FOR UPDATE

        │

        ▼

Database Row Locked

        │

        ▼

Transaction B

        │

 Waiting...

        │

        ▼

Commit

        │

        ▼

Lock Released
```

---

# 📌 Summary

```
Pessimistic Locking

↓

Database Row Lock

↓

PESSIMISTIC_READ

↓

PESSIMISTIC_WRITE

↓

PESSIMISTIC_FORCE_INCREMENT

↓

FOR UPDATE

↓

Lock Timeout

↓

Deadlock

↓

Critical Transactions

↓

Safe Updates
```