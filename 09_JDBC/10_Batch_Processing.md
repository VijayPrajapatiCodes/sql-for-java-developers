# 📚 Lecture 10 - Batch Processing

---

# 🎯 What is Batch Processing?

Batch Processing is a JDBC feature that allows multiple SQL statements to be grouped together and executed in a single database call.

Instead of sending

```
One Query

↓

One Database Call
```

again and again,

we send

```
Many Queries

↓

Single Database Call
```

This improves performance.

---

# Why Batch Processing?

Suppose

You need to insert

```
10,000 Students
```

Normal Way

```
Insert

↓

Database

↓

Insert

↓

Database

↓

Insert

↓

Database

...
```

Database receives

10,000 requests.

---

With Batch

```
10,000 Inserts

↓

One Batch

↓

Database

↓

Done
```

Only one batch request is sent.

---

# Real World Example

Payroll System

```
Update Salary

↓

5000 Employees
```

Instead of

5000 Updates

Use

```
Batch Processing
```

---

# How Batch Processing Works?

```
Java

↓

PreparedStatement

↓

addBatch()

↓

addBatch()

↓

addBatch()

↓

executeBatch()

↓

Database
```

---

# Important Methods

---

## addBatch()

Adds SQL statements to the batch.

```java
ps.addBatch();
```

---

## executeBatch()

Executes all batched SQL statements.

```java
int[] result =
ps.executeBatch();
```

Returns

```
Array of affected rows.
```

---

## clearBatch()

Removes all SQL statements from the batch.

```java
ps.clearBatch();
```

---

# Example

```java
String sql =
"INSERT INTO students(name,age)
VALUES(?,?)";

PreparedStatement ps =
connection.prepareStatement(sql);

ps.setString(1,"Ram");
ps.setInt(2,20);
ps.addBatch();

ps.setString(1,"Rahul");
ps.setInt(2,21);
ps.addBatch();

ps.setString(1,"Amit");
ps.setInt(2,22);
ps.addBatch();

int[] result =
ps.executeBatch();
```

---

# Internal Working

Without Batch

```
Java

↓

Query

↓

Database

↓

Query

↓

Database

↓

Query

↓

Database
```

---

With Batch

```
Java

↓

Batch

↓

Database

↓

Execute All
```

---

# Batch + Transaction

Best Practice

```java
connection.setAutoCommit(false);

...

ps.executeBatch();

connection.commit();
```

If an error occurs

```java
connection.rollback();
```

This ensures all-or-nothing behavior.

---

# Return Value

```java
int[] result =
ps.executeBatch();
```

Example

```
[1,1,1]
```

Meaning

```
3 Rows Inserted Successfully.
```

---

# Advantages

✔ Faster

✔ Fewer Database Calls

✔ Better Network Efficiency

✔ Better Performance

✔ Enterprise Standard

---

# Disadvantages

❌ Harder Error Handling

❌ Memory Usage Increases for Huge Batches

---

# Batch Size

Suppose

```
1,00,000 Records
```

Don't execute one huge batch.

Instead

```
1000

↓

executeBatch()

↓

clearBatch()

↓

Next 1000
```

This is the industry approach.

---

# Real World Uses

✔ Bulk Student Import

✔ Employee Salary Update

✔ Inventory Update

✔ Bank Interest Calculation

✔ Order Processing

✔ CSV Import

✔ Excel Import

✔ Data Migration

---

# Batch vs Normal Processing

| Normal | Batch |
|----------|--------|
| One SQL at a time | Multiple SQL together |
| More Database Calls | Fewer Database Calls |
| Slower | Faster |
| More Network Traffic | Less Network Traffic |
| Less Efficient | Highly Efficient |

---

# Best Practices

✔ Use PreparedStatement.

✔ Execute in batches.

✔ Commit after executeBatch().

✔ Rollback on failure.

✔ Keep reasonable batch size (e.g., 500–1000, depending on workload).

---

# Common Mistakes

❌ Creating huge batches.

❌ Forgetting executeBatch().

❌ Forgetting commit().

❌ Not calling clearBatch() when reusing the statement.

---

# Interview Questions

### Q1. What is Batch Processing?

Executing multiple SQL statements together in one database call.

---

### Q2. Why is Batch Processing faster?

Because it reduces database round trips and network overhead.

---

### Q3. Which methods are used?

```
addBatch()

executeBatch()

clearBatch()
```

---

### Q4. What does executeBatch() return?

An `int[]` containing the update count for each statement.

---

### Q5. Should Batch Processing use Transactions?

Yes.

Use

```
setAutoCommit(false)

↓

executeBatch()

↓

commit()
```

for consistency.

---

# Visualization

```
Java

↓

PreparedStatement

↓

addBatch()

↓

addBatch()

↓

addBatch()

↓

executeBatch()

↓

Database

↓

Result
```

---

# 📌 Summary

Batch Processing

↓

Multiple SQL Statements

↓

addBatch()

↓

executeBatch()

↓

clearBatch()

↓

Fewer Database Calls

↓

Higher Performance

↓

Enterprise Standard