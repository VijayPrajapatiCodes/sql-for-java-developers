# 📚 Lecture 21 - Performance Optimization (Spring Data JPA Masterclass)

---

# 🎯 Why Performance Optimization?

A feature can be

✔ Correct

✔ Tested

✔ Bug Free

Still

```
Slow
```

because of

```
Bad Database Access
```

Performance optimization means

```
Less Memory

+

Less CPU

+

Less SQL

+

Faster Response
```

---

# Hibernate Request Lifecycle

```
Client

↓

Controller

↓

Service

↓

Repository

↓

Hibernate

↓

Persistence Context

↓

SQL Generator

↓

JDBC

↓

Database
```

Every optimization targets one or more of these layers.

---

# 1. First Level Cache ⭐⭐⭐⭐⭐

Also Called

```
Persistence Context
```

Every

```
EntityManager

(Session)
```

Has

Its Own

Cache.

Example

```java
Student s1 = repository.findById(1L).orElseThrow();

Student s2 = repository.findById(1L).orElseThrow();
```

Generated SQL

```sql
SELECT * FROM student WHERE id = 1;
```

Only

```
One Query
```

Because

Second Call

Returns

Cached Entity.

---

# Internal Flow

```
findById()

↓

Persistence Context

↓

Found?

↓

Yes

↓

Return Entity

↓

No SQL
```

---

# 2. Second Level Cache ⭐⭐⭐⭐⭐

Unlike First-Level Cache

Second-Level Cache

Is

```
Shared
```

Across Sessions.

Example

```
Request 1

↓

Loads Product

↓

Stored

↓

Redis / Ehcache / Caffeine

↓

Request 2

↓

No Database Hit
```

Hibernate requires a cache provider and appropriate configuration for second-level caching.

---

# 3. Query Cache

Entity Cache

Caches

Entities.

Query Cache

Caches

```
Query Results
```

Example

```java
SELECT *

FROM products

WHERE category='Laptop'
```

Next Time

Result

Can Come

From Cache.

Query cache is useful only for relatively stable data and is typically used together with the second-level cache.

---

# 4. N+1 Query Problem ⭐⭐⭐⭐⭐

Suppose

100 Orders.

Every Order

Has

Customer.

Without Optimization

```
1 Query

↓

Orders

+

100 Queries

↓

Customers

=

101 Queries
```

---

# Solution

```
JOIN FETCH
```

Example

```java
@Query("""

SELECT o

FROM Order o

JOIN FETCH o.customer

""")
```

Only

```
One Query
```

---

# 5. EntityGraph ⭐⭐⭐⭐⭐

Instead

Of

Changing

FetchType

Use

```java
@EntityGraph(
attributePaths={"customer"}
)
```

Only

This Query

Loads

Customer.

Flexible

And

Production Friendly.

---

# 6. DTO Projection ⭐⭐⭐⭐⭐

Never Return

Huge Entity

If API Needs

Only

```
Name

Price
```

Example

```java
record ProductDto(

String name,

Double price

){}
```

JPQL

```java
SELECT new

com.demo.ProductDto(

p.name,

p.price

)

FROM Product p
```

Less Data

↓

Faster API.

---

# 7. Batch Inserts ⭐⭐⭐⭐⭐

Wrong

```java
for(Product p:list){

repository.save(p);

}
```

Many SQL Statements.

Better

```properties
spring.jpa.properties.hibernate.jdbc.batch_size=50
```

Hibernate groups compatible INSERT/UPDATE statements into batches, reducing database round trips.

---

# 8. Batch Updates

Update

1000 Records

One By One

↓

Slow.

Batch

↓

Faster.

Remember

Large batches should be tuned according to database capabilities and memory usage.

---

# 9. Pagination ⭐⭐⭐⭐⭐

Wrong

```
Load

100000 Records
```

Correct

```java
PageRequest.of(0,20)
```

Only

20 Records.

---

# 10. Read-Only Transactions

If

No Update

Use

```java
@Transactional(
readOnly=true
)
```

Benefits

✔ Can reduce unnecessary dirty checking.

✔ Clearly expresses intent.

The exact optimizations depend on the JPA provider and database.

---

# 11. Lazy Loading

Prefer

```
LAZY
```

Unless

Relationship

Always Needed.

Reason

```
Less Memory

Less SQL
```

---

# 12. Avoid EAGER Everywhere

Wrong

```
@OneToMany

EAGER
```

Huge Data

Loads

Automatically.

Prefer

```
LAZY
```

And

Explicit Fetch

When Needed.

---

# 13. Indexing ⭐⭐⭐⭐⭐

Suppose

Query

```sql
SELECT *

FROM users

WHERE email='abc@gmail.com'
```

Without Index

Database

Scans

Whole Table.

With Index

Search

Becomes

Much Faster.

Indexes improve read performance but increase storage usage and slightly slow INSERT/UPDATE/DELETE operations.

---

# 14. SQL Logging

Enable

```properties
spring.jpa.show-sql=true

logging.level.org.hibernate.SQL=DEBUG

logging.level.org.hibernate.orm.jdbc.bind=TRACE
```

Useful

For

Finding

Extra Queries.

---

# 15. Hibernate Statistics

Enable

```properties
spring.jpa.properties.hibernate.generate_statistics=true
```

Shows

```
Query Count

Cache Hits

Cache Misses

Flush Count

Entity Loads
```

Useful

During Performance Testing.

---

# 16. Flush Carefully

Every

```
flush()
```

Synchronizes

Persistence Context

With

Database.

Too Many

Flushes

↓

Poor Performance.

---

# 17. Streaming Large Data

Instead

Of

Loading

100000 Rows

At Once

Use

Streams

or

Chunk Processing.

Example

```java
Stream<Product>

findAllBy();
```

Always close streams properly and process them within an active transaction.

---

# 18. Avoid Large Entities

Bad

```
Product

↓

100 Fields
```

Better

Split

Into

Smaller

Entities

Or

Use DTOs.

---

# 19. Connection Pooling

Always

Use

```
HikariCP
```

Default

In

Spring Boot.

Avoid

Creating

New

Connections

Repeatedly.

---

# 20. Open Session In View (OSIV)

OSIV

Allows

Lazy Loading

After

Service Layer.

Pros

✔ Convenience.

Cons

❌ Hidden Queries.

❌ Harder To Optimize.

Many production teams disable OSIV and fetch all required data explicitly.

---

# Performance Comparison

| Technique | Benefit |
|-----------|---------|
| First-Level Cache | Avoid duplicate queries within a session |
| Second-Level Cache | Share cached data across sessions |
| Fetch Join | Eliminate many N+1 issues |
| EntityGraph | Per-query fetch plan |
| DTO Projection | Smaller payloads |
| Pagination | Reduced memory usage |
| Batch Processing | Fewer database round trips |
| Indexing | Faster lookups |
| Read-Only Transactions | Reduced overhead for reads |

---

# Production Checklist ⭐⭐⭐⭐⭐

✔ Prefer LAZY.

✔ Use DTOs for REST APIs.

✔ Monitor generated SQL.

✔ Avoid N+1 Queries.

✔ Use Pagination.

✔ Create Proper Indexes.

✔ Batch Large Operations.

✔ Keep Transactions Short.

✔ Enable Monitoring.

✔ Benchmark Before Optimizing.

---

# Common Mistakes

❌ Returning entities directly from REST APIs.

❌ FetchType.EAGER everywhere.

❌ Loading complete tables into memory.

❌ Ignoring SQL logs.

❌ Missing indexes.

❌ Calling save() repeatedly inside large loops without batching.

❌ Not measuring before optimizing.

---

# Interview Questions

### Q1. What is First-Level Cache?

Session-level cache managed automatically by Hibernate.

---

### Q2. Difference between First and Second-Level Cache?

First-Level

↓

Session Scoped.

Second-Level

↓

Shared Across Sessions.

---

### Q3. Best solution for N+1?

Depends on the use case:

✔ Fetch Join

✔ EntityGraph

✔ DTO Projection

✔ Batch Fetching

---

### Q4. Why use DTO Projection?

Reduce unnecessary data transfer and improve performance.

---

### Q5. Why is Pagination important?

It prevents loading huge datasets into memory.

---

### Q6. Why should LAZY be preferred?

It avoids loading related entities until they are actually needed.

---

### Q7. What is JDBC Batching?

Grouping multiple SQL statements to reduce database round trips.

---

### Q8. Should SQL logging be enabled in production?

Generally not at DEBUG/TRACE because of performance and log volume. Enable temporarily for troubleshooting.

---

# Visualization

```
Client

↓

Controller

↓

Service

↓

Repository

↓

Hibernate

↓

Cache

↓

SQL

↓

Database

↓

Optimized Response
```

---

# 📌 Grand Summary

```
Performance

↓

Cache

↓

Fetch Strategy

↓

DTO

↓

Pagination

↓

Batching

↓

Indexing

↓

SQL Logging

↓

Statistics

↓

Connection Pool

↓

OSIV

↓

Enterprise Optimization
```