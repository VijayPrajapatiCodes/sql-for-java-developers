# 📚 Lecture 3 - B-Tree Index

---

# 🎯 What is a B-Tree?

B-Tree (Balanced Tree) is a self-balancing tree data structure used by databases to store indexes efficiently.

Its goal is:

✔ Fast Search

✔ Fast Insert

✔ Fast Delete

✔ Minimum Disk Access

---

# Why Not Use an Array?

Imagine

1

2

3

4

5

...

10 Million Rows

Searching

9999999

Without Binary Search

↓

10 Million Comparisons

Insert New Value

↓

Shift Millions of Elements

Very Expensive.

---

# Why Not Use Linked List?

Linked List

↓

Sequential Traversal

↓

O(n)

Slow Searching

---

# Why Not Use Binary Search Tree (BST)?

BST Example

```

50
\
60
\
70
\
80
\
90

```

Worst Case

Height = n

Searching

O(n)

Very Slow

---

# B-Tree

Balanced Automatically

```

            40
        /         \
      20           60
    /   \        /    \
 10    30    50      80

```

Height is small.

Searching becomes fast.

---

# Why "Balanced"?

No branch becomes extremely long.

Every leaf node stays almost at the same level.

This keeps search performance consistent.

---

# Internal Structure

Each node stores

✔ Keys

✔ Child Pointers

Example

```

+-----------------------+
|20 |40 |60 |
+-----------------------+
 /    |     |     \
/     |     |      \

```

Unlike a Binary Tree,

one node can contain multiple keys.

---

# Searching

Suppose

Search = 55

Tree

```

              40
          /          \
      20             60
                   /     \
                 50       80

```

Step 1

55 > 40

↓

Go Right

Step 2

55 < 60

↓

Go Left

Step 3

50

↓

Next Pointer

↓

Found Nearby

Very few comparisons.

---

# Time Complexity

Searching

O(log n)

Insertion

O(log n)

Deletion

O(log n)

Millions of rows

↓

Very Fast

---

# Insertion Example

Existing

```

      40
    /    \
20        60

```

Insert

50

```

      40
    /    \
20        60
         /
       50

```

Still Balanced.

---

# What if Node Becomes Full?

Database splits the node.

Example

Before

```

20 30 40 50

```

After Split

```

      40
    /    \
20 30    50

```

Called

Node Splitting

This keeps the tree balanced.

---

# Deletion

Delete

30

Tree reorganizes automatically.

Sometimes

Merge

Sometimes

Redistribution

Tree remains balanced.

---

# Height of Tree

Suppose

10 Million Records

Binary Search Tree

Height

Can become

10 Million

Worst Case

------------------------

B-Tree

Height

Around a few levels

Very small height.

Fewer disk reads.

---

# Why Databases Love B-Trees?

✔ Balanced

✔ Fast Search

✔ Fast Insert

✔ Fast Delete

✔ Sequential Traversal

✔ Range Queries

Perfect for databases.

---

# What is B+Tree?

Important

MySQL InnoDB

Does NOT use a classic B-Tree.

It uses

B+Tree.

Difference

B-Tree

↓

Data may exist in internal nodes.

B+Tree

↓

Internal nodes contain only keys.

Actual data exists only in leaf nodes.

Leaf nodes are linked together.

---

# B+Tree Visualization

```

            [40 | 80]

          /     |      \

[10 20] [50 60] [90 100]

↓

↓

↓

Leaf Nodes Linked

```

10 ↔ 20 ↔ 50 ↔ 60 ↔ 90 ↔ 100

Range queries become extremely fast.

---

# Why B+Tree is Better?

Suppose

```

SELECT *

FROM employee

WHERE salary BETWEEN 50000 AND 70000;

```

B+Tree

↓

Reach first value

↓

Follow linked leaf nodes

↓

Done

No need to search repeatedly.

---

# SQL Example

```sql
CREATE INDEX idx_salary
ON employee(salary);
```

Now

```sql
SELECT *
FROM employee
WHERE salary BETWEEN 50000 AND 70000;
```

Database uses

B+Tree Index

---

# Spring Boot Example

Repository

```java
List<Employee>
findBySalaryBetween(
BigDecimal min,
BigDecimal max
);
```

Generated SQL

```sql
SELECT *
FROM employee
WHERE salary BETWEEN ? AND ?;
```

With B+Tree

↓

Fast Range Scan

---

# Real World Examples

Amazon

Price Filter

↓

B+Tree

--------------------

Bank

Transaction Date

↓

B+Tree

--------------------

Hospital

Patient Age

↓

B+Tree

--------------------

College ERP

Roll Number

↓

B+Tree

--------------------

Instagram

Username Search

↓

B+Tree

---

# Best Practices

✔ Default choice for indexes.

✔ Excellent for WHERE.

✔ Excellent for ORDER BY.

✔ Excellent for BETWEEN.

✔ Excellent for JOIN.

---

# Common Mistakes

❌ Thinking B-Tree stores every row.

❌ Confusing Binary Tree with B-Tree.

❌ Ignoring node splitting.

❌ Forgetting B+Tree leaf node links.

---

# Interview Questions

Q1. What is a B-Tree?

Q2. Why is B-Tree balanced?

Q3. Why not Binary Search Tree?

Q4. What is node splitting?

Q5. Why is searching O(log n)?

Q6. Does MySQL use B-Tree?

Answer

InnoDB primarily uses B+Tree indexes.

Q7. Difference between B-Tree and B+Tree?

B+Tree stores actual data in leaf nodes and links leaf nodes together.

Q8. Why are range queries fast in B+Tree?

Because leaf nodes are linked sequentially.

---

# Comparison

| Feature | BST | B-Tree | B+Tree |
|----------|-----|--------|---------|
| Balanced | ❌ | ✅ | ✅ |
| Search | O(n) Worst | O(log n) | O(log n) |
| Range Query | Poor | Good | Excellent |
| Used in MySQL | ❌ | Concept | ✅ |
| Leaf Links | ❌ | ❌ | ✅ |

---

# 📌 Summary

B-Tree

↓

Balanced Tree

↓

Fast Search

↓

Fast Insert

↓

Fast Delete

↓

Small Height

↓

Node Splitting

--------------------------

MySQL InnoDB

↓

B+Tree

↓

Leaf Nodes Store Data

↓

Leaf Nodes Linked

↓

Excellent Range Queries

↓

Production Ready