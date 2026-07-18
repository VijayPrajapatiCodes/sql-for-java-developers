# 📚 Lecture 8 - JPQL (Java Persistence Query Language)

---

# 🎯 What is JPQL?

JPQL (Java Persistence Query Language) is an object-oriented query language used to query JPA Entities instead of database tables.

Think like this

```
SQL

↓

Table

↓

Columns
```

JPQL

```
↓

Entity

↓

Fields
```

---

# Why JPQL?

Suppose

Database Table

```
students
```

Entity

```java
@Entity
public class Student {

    private String name;

    private int age;

}
```

SQL

```sql
SELECT *
FROM students
WHERE age > 18;
```

JPQL

```jpql
SELECT s
FROM Student s
WHERE s.age > 18
```

Notice

```
Student

NOT

students
```

Because JPQL works with

```
Entity

NOT

Table
```

---

# SQL vs JPQL ⭐⭐⭐⭐⭐

| SQL | JPQL |
|------|------|
| Table Name | Entity Name |
| Column Name | Field Name |
| Database Specific | Database Independent |
| Returns Rows | Returns Objects |
| Uses Tables | Uses Entities |

---

# Internal Working

```
JPQL

↓

Hibernate

↓

SQL

↓

Database
```

Example

```jpql
SELECT s FROM Student s
```

Hibernate converts

```sql
SELECT *
FROM students;
```

---

# @Query Annotation

Used to write custom JPQL inside Repository.

Example

```java
@Query("SELECT s FROM Student s")
List<Student> getAllStudents();
```

Package

```java
import org.springframework.data.jpa.repository.Query;
```

---

# Selecting All Records

```java
@Query("SELECT s FROM Student s")
List<Student> findAllStudents();
```

Equivalent SQL

```sql
SELECT *
FROM students;
```

---

# WHERE Clause

```java
@Query("""
SELECT s
FROM Student s
WHERE s.age > 18
""")
List<Student> getAdults();
```

---

# Named Parameters ⭐⭐⭐⭐⭐

Preferred way.

Example

```java
@Query("""
SELECT s
FROM Student s
WHERE s.name = :name
""")
List<Student> findByName(
        @Param("name") String name
);
```

Package

```java
import org.springframework.data.repository.query.Param;
```

Generated SQL

```sql
SELECT *
FROM students
WHERE name = ?
```

---

# Positional Parameters

```java
@Query("""
SELECT s
FROM Student s
WHERE s.age > ?1
""")
List<Student> getStudents(int age);
```

```
?1

means

First Parameter
```

Industry Recommendation

✔ Prefer Named Parameters.

---

# Multiple Parameters

```java
@Query("""
SELECT s
FROM Student s
WHERE s.name = :name
AND s.age = :age
""")
List<Student> search(
        @Param("name") String name,
        @Param("age") int age
);
```

---

# LIKE Query

```java
@Query("""
SELECT s
FROM Student s
WHERE s.name LIKE %:keyword%
""")
List<Student> search(
        @Param("keyword") String keyword
);
```

---

# ORDER BY

```java
@Query("""
SELECT s
FROM Student s
ORDER BY s.salary DESC
""")
List<Student> getHighestSalary();
```

---

# BETWEEN

```java
@Query("""
SELECT s
FROM Student s
WHERE s.age BETWEEN :start AND :end
""")
List<Student> getStudents(
        int start,
        int end
);
```

---

# IN Clause

```java
@Query("""
SELECT s
FROM Student s
WHERE s.age IN :ages
""")
List<Student> findStudents(
        List<Integer> ages
);
```

---

# Aggregate Functions

Count

```java
@Query("""
SELECT COUNT(s)
FROM Student s
""")
long totalStudents();
```

Average

```java
@Query("""
SELECT AVG(s.salary)
FROM Student s
""")
Double averageSalary();
```

Maximum

```java
@Query("""
SELECT MAX(s.salary)
FROM Student s
""")
Double maxSalary();
```

Minimum

```java
@Query("""
SELECT MIN(s.salary)
FROM Student s
""")
Double minSalary();
```

Sum

```java
@Query("""
SELECT SUM(s.salary)
FROM Student s
""")
Double totalSalary();
```

---

# GROUP BY

```java
@Query("""
SELECT s.department,
COUNT(s)
FROM Student s
GROUP BY s.department
""")
List<Object[]> departmentWiseCount();
```

---

# HAVING

```java
@Query("""
SELECT s.department,
COUNT(s)
FROM Student s
GROUP BY s.department
HAVING COUNT(s)>5
""")
List<Object[]> departments();
```

---

# UPDATE Query ⭐⭐⭐⭐⭐

```java
@Modifying
@Transactional
@Query("""
UPDATE Student s
SET s.salary = :salary
WHERE s.id = :id
""")
int updateSalary(
        Long id,
        Double salary
);
```

Important

```
@Modifying

+

@Transactional
```

are required for update/delete JPQL.

---

# DELETE Query

```java
@Modifying
@Transactional
@Query("""
DELETE
FROM Student s
WHERE s.id=:id
""")
void deleteStudent(Long id);
```

---

# JOIN ⭐⭐⭐⭐⭐

Suppose

```
Department

↓

Students
```

JPQL

```java
@Query("""
SELECT s
FROM Student s
JOIN s.department d
WHERE d.name=:name
""")
List<Student> getStudents(
String name
);
```

Notice

```
JOIN

Entity Relationship

NOT

Foreign Key Column
```

---

# Constructor Projection (DTO)

Instead of returning Entity

Return DTO.

DTO

```java
public record StudentDTO(
        String name,
        String email
){}
```

JPQL

```java
@Query("""
SELECT new
com.demo.dto.StudentDTO(
s.name,
s.email
)
FROM Student s
""")
List<StudentDTO> getStudents();
```

---

# EXISTS Example

```java
@Query("""
SELECT CASE
WHEN COUNT(s)>0
THEN true
ELSE false
END
FROM Student s
WHERE s.email=:email
""")
boolean exists(String email);
```

---

# Subquery

```java
@Query("""
SELECT s
FROM Student s
WHERE s.salary >
(
SELECT AVG(s2.salary)
FROM Student s2
)
""")
List<Student> highSalary();
```

---

# Native Query

If JPQL is not enough

```java
@Query(
value="""
SELECT *
FROM students
WHERE age>18
""",
nativeQuery=true
)
List<Student> getStudents();
```

Now

Database SQL

NOT JPQL.

---

# JPQL vs Derived Query

| Derived Query | JPQL |
|---------------|------|
| Easy | Medium |
| No Query | Query Written |
| Small Queries | Complex Queries |
| Auto Generated | Developer Controlled |

---

# Best Practices

✔ Prefer Derived Queries for simple conditions.

✔ Use JPQL for medium-complex queries.

✔ Use Named Parameters.

✔ Return DTOs when only a few columns are required.

✔ Keep JPQL readable.

---

# Common Mistakes

❌ Using table names instead of entity names.

❌ Using column names instead of field names.

❌ Forgetting @Modifying for UPDATE/DELETE.

❌ Missing @Transactional on modifying queries.

❌ Returning Entity when DTO is sufficient.

---

# Interview Questions

### Q1. What is JPQL?

An object-oriented query language that queries JPA entities instead of database tables.

---

### Q2. Difference between SQL and JPQL?

SQL works on tables.

JPQL works on entities.

---

### Q3. Why is @Query used?

To write custom JPQL or native SQL queries.

---

### Q4. What is the difference between Named and Positional Parameters?

Named Parameters use names like `:name`.

Positional Parameters use indexes like `?1`.

Named Parameters are generally more readable.

---

### Q5. Why is @Modifying required?

Because UPDATE and DELETE queries change data, not just read it.

---

### Q6. Can JPQL perform JOIN?

Yes.

It joins entity relationships.

---

### Q7. Can JPQL use database-specific functions?

Not directly.

For database-specific SQL features, use a Native Query when appropriate.

---

# Visualization

```
Repository

        │

        ▼

@Query

        │

        ▼

JPQL

        │

        ▼

Hibernate

        │

        ▼

SQL

        │

        ▼

Database
```

---

# 📌 Summary

JPQL

↓

Entity

↓

Fields

↓

@Query

↓

Named Parameters

↓

JOIN

↓

GROUP BY

↓

DTO Projection

↓

Hibernate

↓

SQL

↓

Database