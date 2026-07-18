# 📚 Lecture 7 - Derived Query Methods

---

# 🎯 What are Derived Query Methods?

Derived Query Methods are repository methods where Spring Data JPA automatically generates SQL based on the method name.

You only write

```java
findByName(String name)
```

Spring automatically creates SQL like

```sql
SELECT *
FROM students
WHERE name = ?
```

No SQL.

No JPQL.

Only Method Name.

---

# Why Derived Query Methods?

Without Spring Data

```sql
SELECT *
FROM students
WHERE email=?
```

Using JDBC

↓

PreparedStatement

↓

SQL

↓

ResultSet

Lots of code.

With Spring Data

```java
repository.findByEmail(email);
```

Done.

---

# Internal Working

```
Application Starts

↓

Repository Scanned

↓

Method Name Parsed

↓

Query Generated

↓

Ready
```

Example

```java
findByName()
```

becomes

```sql
SELECT *
FROM students
WHERE name=?
```

Automatically.

---

# Basic Syntax

```
findBy

+

Field Name
```

Example

```java
findByName(String name)
```

```java
findByAge(int age)
```

```java
findByEmail(String email)
```

---

# Example Entity

```java
@Entity
public class Student{

    @Id
    private Long id;

    private String name;

    private String email;

    private int age;

    private double salary;

    private boolean active;

}
```

---

# findByName()

```java
List<Student>

findByName(String name);
```

Generated SQL

```sql
SELECT *
FROM students
WHERE name=?
```

---

# findByEmail()

```java
Optional<Student>

findByEmail(String email);
```

Generated SQL

```sql
SELECT *
FROM students
WHERE email=?
```

---

# findByAge()

```java
List<Student>

findByAge(int age);
```

---

# Greater Than

```java
findByAgeGreaterThan(int age);
```

SQL

```sql
WHERE age > ?
```

---

# Less Than

```java
findByAgeLessThan(int age);
```

---

# Greater Than Equal

```java
findByAgeGreaterThanEqual(int age);
```

---

# Less Than Equal

```java
findByAgeLessThanEqual(int age);
```

---

# Between

```java
findByAgeBetween(int start,int end);
```

SQL

```sql
WHERE age BETWEEN ? AND ?
```

---

# Like

```java
findByNameLike(String pattern);
```

Example

```
Vi%
```

---

# Containing ⭐⭐⭐⭐⭐

Most Used

```java
findByNameContaining(String text);
```

SQL

```sql
WHERE name LIKE '%text%'
```

---

# Starting With

```java
findByNameStartingWith(String prefix);
```

SQL

```sql
LIKE 'Vi%'
```

---

# Ending With

```java
findByNameEndingWith(String suffix);
```

SQL

```sql
LIKE '%Raj'
```

---

# Ignore Case

```java
findByNameIgnoreCase(String name);
```

---

# AND

```java
findByNameAndAge(
String name,
int age
);
```

SQL

```sql
WHERE name=?

AND age=?
```

---

# OR

```java
findByNameOrEmail(
String name,
String email
);
```

---

# NOT

```java
findByNameNot(String name);
```

---

# IN

```java
findByAgeIn(
List<Integer> ages
);
```

SQL

```sql
WHERE age IN (...)
```

---

# NOT IN

```java
findByAgeNotIn(
List<Integer> ages
);
```

---

# IS NULL

```java
findByEmailIsNull();
```

---

# IS NOT NULL

```java
findByEmailIsNotNull();
```

---

# TRUE

```java
findByActiveTrue();
```

---

# FALSE

```java
findByActiveFalse();
```

---

# ORDER BY

```java
findByOrderBySalaryAsc();
```

```java
findByOrderBySalaryDesc();
```

---

# Top Records

```java
findTop5ByOrderBySalaryDesc();
```

Generated SQL

```sql
SELECT *

ORDER BY salary DESC

LIMIT 5
```

---

# First Record

```java
findFirstByOrderByAgeAsc();
```

---

# Count

```java
countByActiveTrue();
```

SQL

```sql
SELECT COUNT(*)
```

---

# Exists

```java
existsByEmail(
String email
);
```

Returns

```
true

false
```

---

# Delete

```java
deleteByEmail(
String email
);
```

---

# Distinct

```java
findDistinctByAge(
int age
);
```

---

# Complex Query

```java
findByNameContainingAndAgeGreaterThanAndActiveTrue(
String name,
int age
);
```

Generated SQL

```sql
SELECT *

FROM students

WHERE name LIKE ?

AND age>?

AND active=true
```

---

# Keyword Cheat Sheet ⭐⭐⭐⭐⭐

| Keyword | SQL |
|----------|-----|
| findBy | WHERE |
| And | AND |
| Or | OR |
| Not | != |
| Between | BETWEEN |
| LessThan | < |
| GreaterThan | > |
| LessThanEqual | <= |
| GreaterThanEqual | >= |
| Like | LIKE |
| Containing | %value% |
| StartingWith | value% |
| EndingWith | %value |
| In | IN |
| NotIn | NOT IN |
| IsNull | IS NULL |
| IsNotNull | IS NOT NULL |
| True | = true |
| False | = false |
| OrderBy | ORDER BY |
| Asc | ASC |
| Desc | DESC |
| Top | LIMIT |
| First | LIMIT 1 |
| ExistsBy | EXISTS |
| CountBy | COUNT |
| DeleteBy | DELETE |

---

# Internal Query Creation

Method

```java
findByNameAndAge()
```

↓

Parser

↓

Identify

```
findBy

Name

And

Age
```

↓

Generate JPQL

↓

Hibernate

↓

SQL

↓

Database

---

# Limitations

Derived Query Methods are great for

✔ Simple Queries

✔ Medium Queries

Not ideal for

❌ Very Complex Reports

❌ Multiple Joins

❌ Aggregations

For those,

Use

```
JPQL

or

Native SQL
```

---

# Best Practices

✔ Keep method names readable.

✔ Use Optional for unique results.

✔ Prefer Derived Queries for simple filters.

✔ Use JPQL for complex business queries.

✔ Avoid excessively long method names.

---

# Common Mistakes

❌ Wrong field names.

❌ Wrong spelling.

❌ Extremely long method names.

❌ Returning List where Optional is expected.

❌ Using Derived Queries for complex analytics.

---

# Interview Questions

### Q1. What are Derived Query Methods?

Repository methods where Spring Data JPA generates queries automatically from the method name.

---

### Q2. Who generates the SQL?

Hibernate generates SQL from the JPQL/query model created by Spring Data JPA.

---

### Q3. Which prefix is most commonly used?

```
findBy
```

---

### Q4. Difference between findBy and existsBy?

findBy returns entities.

existsBy returns a boolean.

---

### Q5. Difference between findByNameLike() and findByNameContaining()?

`Like` expects the caller to provide the pattern (for example `"Vi%"`).

`Containing` automatically generates `%value%`.

---

### Q6. When should Derived Queries not be used?

For very complex joins, aggregations and reporting queries.

---

### Q7. Can Derived Queries return Optional?

Yes.

Example

```java
Optional<Student>

findByEmail(String email);
```

---

# Visualization

```
Method

findByNameAndAge()

        │

        ▼

Spring Data Parser

        │

        ▼

JPQL Generated

        │

        ▼

Hibernate

        │

        ▼

SQL

        │

        ▼

MySQL
```

---

# 📌 Summary

Derived Query Methods

↓

Method Name

↓

Spring Parser

↓

JPQL

↓

Hibernate

↓

SQL

↓

Database

↓

No Manual Query Required