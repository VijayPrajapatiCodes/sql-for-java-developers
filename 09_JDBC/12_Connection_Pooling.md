# 📚 Lecture 12 - Connection Pooling

---

# 🎯 What is Connection Pooling?

Connection Pooling is a technique where database connections are created in advance and stored in a pool.

Whenever an application needs a connection,

it borrows one from the pool instead of creating a new connection.

After the work is completed,

the connection is returned back to the pool instead of being destroyed.

---

# Why Connection Pooling?

Creating a database connection is expensive.

Every new connection requires

```
Java

↓

Network Communication

↓

Authentication

↓

Permission Check

↓

Database Session Creation

↓

Connection Ready
```

This process takes time.

If every request creates a new connection,

the application becomes slow.

---

# Without Connection Pool

```
User Request

↓

Create Connection

↓

Execute SQL

↓

Close Connection

↓

Destroy Connection
```

Every request repeats the same process.

---

# With Connection Pool

```
Application Starts

↓

Create 10 Connections

↓

Store in Pool

↓

User Request

↓

Borrow Connection

↓

Execute SQL

↓

Return Connection to Pool
```

No need to create a connection every time.

---

# Real World Example

Imagine a restaurant.

Without Pool

```
Every customer

↓

Build New Chair

↓

Sit

↓

Destroy Chair
```

Very inefficient.

With Pool

```
Restaurant already has chairs.

Customer comes.

↓

Uses Chair.

↓

Leaves.

↓

Chair becomes available again.
```

Database connections work in the same way.

---

# Internal Working

```
Application Starts

↓

Connection Pool Created

↓

10 Connections Ready

↓

Request Comes

↓

Borrow Connection

↓

Execute Query

↓

Return Connection

↓

Next Request
```

---

# Benefits

✔ Faster Response Time

✔ Better Performance

✔ Less CPU Usage

✔ Reduced Database Load

✔ Better Scalability

✔ Production Ready

---

# Popular Connection Pool Libraries

| Library | Status |
|----------|--------|
| HikariCP | ⭐ Recommended |
| Apache DBCP | Good |
| C3P0 | Older |
| Tomcat JDBC Pool | Good |

Today,

```
HikariCP

↓

Industry Standard
```

---

# What is HikariCP?

HikariCP is a high-performance JDBC Connection Pool.

Spring Boot uses

```
HikariCP

by Default
```

No extra configuration is needed if the dependency is available.

---

# HikariCP Architecture

```
Spring Boot

↓

HikariCP

↓

Connection Pool

↓

MySQL
```

---

# Pool Lifecycle

```
Application Starts

↓

Create Pool

↓

Create Connections

↓

Application Running

↓

Borrow Connection

↓

Return Connection

↓

Application Stops

↓

Close All Connections
```

---

# Pool Size

Example

```
Maximum Pool Size

=

10
```

Meaning

Maximum

```
10 Connections
```

can be active at the same time.

If all connections are busy,

new requests wait until one becomes available.

---

# Spring Boot Configuration

application.properties

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/studentdb
spring.datasource.username=root
spring.datasource.password=root

spring.datasource.hikari.maximum-pool-size=10
spring.datasource.hikari.minimum-idle=5
spring.datasource.hikari.connection-timeout=30000
spring.datasource.hikari.idle-timeout=600000
spring.datasource.hikari.max-lifetime=1800000
```

---

# Important Properties

Maximum Pool Size

```properties
spring.datasource.hikari.maximum-pool-size=10
```

Maximum active connections.

---

Minimum Idle

```properties
spring.datasource.hikari.minimum-idle=5
```

Minimum connections always ready.

---

Connection Timeout

```properties
spring.datasource.hikari.connection-timeout=30000
```

Maximum waiting time (milliseconds) before throwing an exception.

---

Idle Timeout

```properties
spring.datasource.hikari.idle-timeout=600000
```

Unused connections are closed after this time.

---

Max Lifetime

```properties
spring.datasource.hikari.max-lifetime=1800000
```

Maximum lifetime of a connection before it is replaced.

---

# Connection Pool vs Normal Connection

| Normal JDBC | Connection Pool |
|--------------|----------------|
| New Connection Every Time | Reuse Existing Connections |
| Slow | Fast |
| High CPU Usage | Low CPU Usage |
| Poor Scalability | Excellent Scalability |
| Not Production Ready | Production Ready |

---

# Common Problems

## Connection Leak

A borrowed connection is never returned.

Example

```java
Connection con = dataSource.getConnection();

// Forgot to close
```

Eventually,

the pool runs out of available connections.

Always use

```java
try-with-resources
```

or close the connection in a finally block.

---

## Pool Exhaustion

Pool Size = 10

11th request arrives.

↓

Application waits until a connection becomes free.

If waiting exceeds the configured timeout,

an exception is thrown.

---

# Best Practices

✔ Use HikariCP.

✔ Always close borrowed connections.

✔ Keep transactions short.

✔ Tune pool size according to workload.

✔ Monitor pool usage in production.

✔ Never keep a connection idle unnecessarily.

---

# Common Mistakes

❌ Creating new connections manually everywhere.

❌ Setting an unnecessarily huge pool size.

❌ Forgetting to close connections.

❌ Long-running transactions that block the pool.

---

# Interview Questions

### Q1. What is Connection Pooling?

A technique of reusing database connections instead of creating a new one for every request.

---

### Q2. Why is Connection Pooling faster?

Because it avoids repeated connection creation, authentication and network overhead.

---

### Q3. What is HikariCP?

A high-performance JDBC connection pool used by Spring Boot by default.

---

### Q4. What is the default Connection Pool in Spring Boot?

```
HikariCP
```

---

### Q5. What happens if all connections are busy?

New requests wait until a connection is available.

If the timeout expires,

an exception is thrown.

---

### Q6. What is a Connection Leak?

A borrowed connection that is never returned to the pool.

---

### Q7. Why shouldn't pool size be very large?

Too many connections increase memory usage and database load. The optimal size depends on the application's workload and the database server's capacity.

---

# Visualization

```
             Spring Boot
                   │
                   ▼
              HikariCP
                   │
      ┌────────────┼────────────┐
      ▼            ▼            ▼
 Connection 1  Connection 2  Connection 3
      │            │            │
      └────────────┼────────────┘
                   ▼
                 MySQL
```

---

# 📌 Summary

Connection Pooling

↓

Reuse Connections

↓

Better Performance

↓

Lower Latency

↓

Higher Scalability

↓

HikariCP

↓

Spring Boot Default

↓

Production Standard