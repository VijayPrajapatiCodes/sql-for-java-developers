# 📚 Lecture 10 - Pagination and Sorting

---

# 🎯 What is Pagination?

Pagination means dividing a large dataset into smaller pages instead of loading everything at once.

Instead of

```
100000 Students
```

Fetch

```
Page 1

↓

20 Students
```

Then

```
Page 2

↓

Next 20 Students
```

---

# Why Pagination?

Suppose Database contains

```
5,000,000

Students
```

Without Pagination

```
SELECT *

FROM students;
```

Problems

❌ Huge Memory Usage

❌ Slow Response

❌ Network Overhead

❌ Browser Freeze

---

# With Pagination

```
SELECT *

LIMIT 20

OFFSET 0
```

Only

20 Records

Loaded.

---

# Real World Examples

Instagram

↓

20 Posts

↓

Scroll

↓

Next 20

------------------

Amazon

↓

20 Products

↓

Next Page

------------------

YouTube

↓

Videos Loaded

↓

Load More

Every major application uses Pagination.

---

# Spring Data Pagination

Spring provides

```
Pageable
```

and

```
Page
```

interfaces.

---

# Pageable

Represents

```
Page Number

+

Page Size

+

Sorting
```

---

# PageRequest

Implementation of Pageable.

Example

```java
Pageable pageable =

PageRequest.of(

0,

10
);
```

Meaning

```
Page Number = 0

Page Size = 10
```

---

# Page Number

Spring starts from

```
0
```

NOT

```
1
```

Example

```
Page 0

↓

First Page
```

---

# Repository

```java
Page<Student>

findAll(Pageable pageable);
```

Already available in

```
JpaRepository
```

No need to write it.

---

# Example

```java
Pageable pageable =

PageRequest.of(

0,

5
);

Page<Student> page =

repository.findAll(pageable);
```

---

# Page Object ⭐⭐⭐⭐⭐

Page contains

✔ Data

✔ Total Pages

✔ Total Elements

✔ Current Page

✔ Is First

✔ Is Last

---

# Important Methods

Content

```java
page.getContent();
```

Total Pages

```java
page.getTotalPages();
```

Total Records

```java
page.getTotalElements();
```

Current Page

```java
page.getNumber();
```

Page Size

```java
page.getSize();
```

Is First

```java
page.isFirst();
```

Is Last

```java
page.isLast();
```

Has Next

```java
page.hasNext();
```

Has Previous

```java
page.hasPrevious();
```

---

# Visualization

```
Database

100 Records

↓

Page Size = 10

↓

Page 0

1-10

↓

Page 1

11-20

↓

Page 2

21-30
```

---

# Sorting

Sorting means arranging data.

Ascending

```
10

20

30
```

Descending

```
30

20

10
```

---

# Sort Object

```java
Sort.by("name");
```

Ascending

Default.

---

# Descending

```java
Sort.by("salary")

.descending();
```

---

# Ascending

```java
Sort.by("salary")

.ascending();
```

---

# Repository Example

```java
List<Student>

students =

repository.findAll(

Sort.by("salary")

.descending()

);
```

---

# Pagination + Sorting ⭐⭐⭐⭐⭐

```java
Pageable pageable =

PageRequest.of(

0,

10,

Sort.by("salary")

.descending()

);
```

Generated SQL (Conceptually)

```sql
SELECT *

FROM students

ORDER BY salary DESC

LIMIT 10

OFFSET 0;
```

---

# Multiple Column Sorting

```java
Sort.by(

"name",

"salary"

);
```

Better Example

```java
Sort.by(

Sort.Order.asc("department"),

Sort.Order.desc("salary")

);
```

SQL

```sql
ORDER BY department ASC,

salary DESC
```

---

# Controller Example

```java
@GetMapping("/students")

public Page<Student>

getStudents(

@RequestParam int page,

@RequestParam int size

){

return repository.findAll(

PageRequest.of(page,size)

);

}
```

API

```
GET

/students?page=0&size=5
```

---

# Dynamic Sorting

```
GET

/students?

sort=name,asc
```

or

```
GET

/students?

sort=salary,desc
```

Spring automatically converts request parameters into a `Pageable` when your controller accepts a `Pageable` argument.

---

# JPQL Pagination

```java
@Query("""

SELECT s

FROM Student s

WHERE s.age>18

""")
Page<Student>

getStudents(

Pageable pageable

);
```

Spring automatically applies pagination to the JPQL query.

---

# Native Query Pagination

```java
@Query(
value="""

SELECT *

FROM students

""",
countQuery="""

SELECT COUNT(*)

FROM students

""",
nativeQuery=true
)
Page<Student>

findAllStudents(

Pageable pageable

);
```

`countQuery` helps Spring calculate the total number of pages.

---

# Slice ⭐⭐⭐⭐

Another pagination interface.

Difference

```
Page

↓

Knows Total Records
```

```
Slice

↓

Doesn't Count Total Records
```

Benefits

✔ Faster

✔ Less Database Work

Useful for

Infinite Scrolling.

---

# Page vs Slice vs List

| Feature | List | Slice | Page |
|----------|------|--------|------|
| Pagination | ❌ | ✔ | ✔ |
| Total Count | ❌ | ❌ | ✔ |
| Metadata | ❌ | Limited | Full |
| Best For | Small Data | Infinite Scroll | Normal APIs |

---

# Infinite Scrolling

Instagram

↓

First 20

↓

Next 20

↓

Next 20

Uses

```
Slice
```

Very often.

---

# Performance Tips ⭐⭐⭐⭐⭐

✔ Never fetch entire tables.

✔ Use Pagination.

✔ Use Sorting.

✔ Create indexes on frequently sorted columns.

✔ Prefer DTO projections when only a few fields are needed.

✔ Avoid very large page sizes.

---

# Common Mistakes

❌ Page Number starts from 1.

Correct

```
Starts from 0
```

---

❌ Fetching all records.

Always use

```
Pageable
```

---

❌ Huge Page Size

Example

```
100000
```

Avoid.

---

❌ Sorting on Non-Indexed Columns

Can slow down large datasets.

---

# Internal Working

```
Controller

↓

Pageable

↓

Repository

↓

Hibernate

↓

SQL

↓

LIMIT

OFFSET

↓

Database

↓

Page Object
```

---

# Best Practices

✔ Default page size

10–50

✔ Validate page size.

✔ Use sorting.

✔ Prefer Page for admin dashboards.

✔ Prefer Slice for infinite scrolling.

✔ Return DTOs when appropriate.

---

# Interview Questions

### Q1. What is Pagination?

Fetching data in smaller chunks instead of loading all records.

---

### Q2. Why is Pagination important?

Improves performance, reduces memory usage and network traffic.

---

### Q3. What is Pageable?

An interface that stores page number, page size and sorting information.

---

### Q4. Difference between Page and Slice?

Page provides total record count.

Slice only knows whether another slice exists.

---

### Q5. What is PageRequest?

The default implementation of Pageable.

---

### Q6. Does page numbering start from 0?

Yes.

Spring Data uses zero-based page indexes.

---

### Q7. Why is countQuery needed in Native Queries?

To calculate the total number of rows for the `Page` metadata.

---

### Q8. Which is better for Infinite Scroll?

```
Slice
```

---

# Visualization

```
Client

      │

GET /students?page=0&size=10

      │

      ▼

Controller

      │

      ▼

Repository

      │

      ▼

Hibernate

      │

      ▼

SELECT *

FROM students

ORDER BY salary DESC

LIMIT 10

OFFSET 0

      │

      ▼

Page<Student>

(Content + Metadata)
```

---

# 📌 Summary

Pagination

↓

Pageable

↓

PageRequest

↓

Page

↓

Slice

↓

Sort

↓

LIMIT

↓

OFFSET

↓

Fast REST APIs