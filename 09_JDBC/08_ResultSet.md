# 📚 Lecture 8 - ResultSet

---

# 🎯 What is ResultSet?

ResultSet is an interface in the `java.sql` package that stores the data returned by a SQL SELECT query.

Whenever a SELECT query executes,

```
Database

↓

Rows Returned

↓

ResultSet
```

ResultSet allows Java to read each row one by one.

---

# Package

```java
java.sql.ResultSet
```

---

# Real Life Example

Imagine

Database is a Book.

You don't read the whole book at once.

You read

Page 1

↓

Page 2

↓

Page 3

Similarly

```
Database Rows

↓

ResultSet Cursor

↓

Read One Row at a Time
```

---

# ResultSet Workflow

```
Java

↓

PreparedStatement

↓

SELECT Query

↓

Database

↓

Rows

↓

ResultSet

↓

Java
```

---

# Example

```java
String sql =
"SELECT * FROM students";

PreparedStatement ps =
connection.prepareStatement(sql);

ResultSet rs =
ps.executeQuery();
```

Now

```
rs
```

contains all rows.

---

# Cursor Concept ⭐⭐⭐⭐⭐

The most important concept.

ResultSet contains a hidden pointer called

```
Cursor
```

Initially

```
Before First Row
```

```
-------------------------
| id | name | age |
-------------------------
| 1  | Ram  | 20  |
| 2  | Ravi | 21  |
| 3  | Amit | 22  |
-------------------------

Cursor

^

(Before First Row)
```

---

# next()

Moves cursor to the next row.

```java
rs.next();
```

Returns

```
true

or

false
```

---

# Example

```java
while(rs.next()){

}
```

Meaning

Keep reading until no rows are left.

---

# Reading Data

Integer

```java
rs.getInt("id");
```

String

```java
rs.getString("name");
```

Double

```java
rs.getDouble("salary");
```

Boolean

```java
rs.getBoolean("active");
```

Date

```java
rs.getDate("dob");
```

---

# Complete Example

```java
while(rs.next()){

    int id =
    rs.getInt("id");

    String name =
    rs.getString("name");

    int age =
    rs.getInt("age");

    System.out.println(
    id + " " + name + " " + age
    );

}
```

---

# Column Name vs Column Index

Using Column Name

```java
rs.getString("name");
```

Using Column Index

```java
rs.getString(2);
```

Column numbering starts from

```
1
```

Example

```
id

↓

1

name

↓

2

age

↓

3
```

---

# Which One is Better?

Column Name

✔ More Readable

✔ Easy Maintenance

✔ Industry Standard

Column Index

✔ Slightly Faster

❌ Hard to Maintain

Industry always prefers

```
Column Name
```

---

# Cursor Movement

Forward

```java
rs.next();
```

Previous

```java
rs.previous();
```

First

```java
rs.first();
```

Last

```java
rs.last();
```

Absolute Position

```java
rs.absolute(5);
```

Relative Position

```java
rs.relative(2);
```

Note:

These methods require a **scrollable ResultSet**.

---

# Types of ResultSet

## 1. TYPE_FORWARD_ONLY

Default.

Cursor moves only forward.

```
↓

↓

↓

```

Fastest.

---

## 2. TYPE_SCROLL_INSENSITIVE

Cursor can move

Forward

Backward

First

Last

Changes in the database after ResultSet creation are generally not reflected.

---

## 3. TYPE_SCROLL_SENSITIVE

Same as above,

but attempts to reflect database changes while reading.

Support depends on the JDBC driver and database.

---

# Concurrency Modes

Read Only

```java
CONCUR_READ_ONLY
```

Read + Update

```java
CONCUR_UPDATABLE
```

---

# Internal Working

```
Database

↓

Execute Query

↓

Rows Generated

↓

Driver

↓

ResultSet

↓

Cursor

↓

Java
```

---

# Best Practices

✔ Always close ResultSet.

✔ Use try-with-resources.

✔ Prefer Column Names.

✔ Check `next()` before reading values.

✔ Use PreparedStatement with ResultSet.

---

# Common Mistakes

❌ Calling `getString()` before `next()`.

❌ Using wrong column names.

❌ Forgetting to close ResultSet.

❌ Assuming ResultSet contains data without checking `next()`.

---

# Interview Questions

### Q1. What is ResultSet?

A JDBC interface that stores data returned by a SELECT query.

---

### Q2. Which package contains ResultSet?

```java
java.sql.ResultSet
```

---

### Q3. What is the Cursor?

A pointer that keeps track of the current row in the ResultSet.

---

### Q4. What does `next()` do?

Moves the cursor to the next row and returns `true` if a row exists.

---

### Q5. Difference between Column Name and Column Index?

Column Name is more readable and maintainable.

Column Index is position-based and more error-prone.

---

### Q6. Which ResultSet type is default?

```
TYPE_FORWARD_ONLY
```

---

### Q7. Can we move backwards in a default ResultSet?

No.

Only scrollable ResultSets support backward movement.

---

# Real World Example

Employee Table

```
id   name    salary

1    Vijay   50000

2    Rahul   40000

3    Aman    45000
```

Java

↓

ResultSet

↓

Read each employee

↓

Display on Screen

---

# Visualization

```
             SELECT Query
                  │
                  ▼
             MySQL Database
                  │
                  ▼
             ResultSet
                  │
         Cursor (Before First)
                  │
                  ▼
        next() → Row 1
                  │
        next() → Row 2
                  │
        next() → Row 3
                  │
        next() → false
```

---

# 📌 Summary

ResultSet

↓

Stores SELECT Query Result

↓

Uses Cursor

↓

Read Row by Row

↓

next()

↓

getInt()

↓

getString()

↓

Column Name Preferred

↓

Foundation of Reading Data in JDBC