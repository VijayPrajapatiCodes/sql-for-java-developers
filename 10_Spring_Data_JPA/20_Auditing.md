# 📚 Lecture 20 - Auditing in Spring Data JPA

---

# 🎯 What is Auditing?

Auditing means

```
Keeping Track

Of

Entity Changes
```

Questions

```
Who Created?

↓

When Created?

↓

Who Updated?

↓

When Updated?
```

Auditing

Automatically

Stores

These Details.

---

# Why Auditing?

Suppose

Employee Record

Changes.

Manager

Asks

```
Who Updated

Salary?
```

Without Auditing

```
Impossible
```

With Auditing

```
User

↓

Time

↓

Old Record

↓

New Record
```

Everything

Can Be Tracked.

---

# Real World Examples

✔ Banking

✔ E-Commerce

✔ Hospital

✔ ERP

✔ CRM

✔ HRMS

✔ Inventory

✔ Government Applications

---

# Audit Fields

Most Projects

Contain

```
createdAt

updatedAt

createdBy

updatedBy
```

Sometimes

Also

```
deleted

deletedAt

deletedBy
```

---

# Required Dependency

Spring Boot Starter Data JPA

Already

Contains

Auditing Support.

No Extra Dependency

Needed.

---

# Enable Auditing

```java
@SpringBootApplication

@EnableJpaAuditing
public class Application {

}
```

Without This

Auditing

Will Not Work.

---

# @CreatedDate ⭐⭐⭐⭐⭐

Stores

```
Creation Time
```

Example

```java
@CreatedDate
private LocalDateTime createdAt;
```

Automatically

Filled

On

INSERT.

---

# @LastModifiedDate ⭐⭐⭐⭐⭐

Stores

```
Last Update Time
```

Example

```java
@LastModifiedDate
private LocalDateTime updatedAt;
```

Automatically

Updated

On

UPDATE.

---

# @CreatedBy ⭐⭐⭐⭐⭐

Stores

```
Who Created
```

Example

```java
@CreatedBy
private String createdBy;
```

Requires

```
AuditorAware
```

---

# @LastModifiedBy ⭐⭐⭐⭐⭐

Stores

```
Who Updated
```

Example

```java
@LastModifiedBy
private String updatedBy;
```

Also

Uses

```
AuditorAware
```

---

# EntityListeners

Every Audited Entity

Must Have

```java
@EntityListeners(
AuditingEntityListener.class
)
```

Otherwise

Audit Fields

Will Not Be Populated.

---

# Complete Entity

```java
@Entity
@EntityListeners(AuditingEntityListener.class)
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;

    @CreatedDate
    private LocalDateTime createdAt;

    @LastModifiedDate
    private LocalDateTime updatedAt;

}
```

---

# How Does It Work?

```
Save Entity

↓

Hibernate

↓

Auditing Listener

↓

Fill Fields

↓

INSERT
```

Later

```
Update Entity

↓

Listener

↓

Update updatedAt

↓

UPDATE
```

---

# SQL Example

Insert

```sql
INSERT INTO employee(

name,

created_at,

updated_at

)

VALUES(

'Rahul',

'2026-07-18',

'2026-07-18'

);
```

Update

```sql
UPDATE employee

SET

name='Vijay',

updated_at='2026-07-19'

WHERE id=1;
```

Notice

```
created_at

Never Changes
```

---

# AuditorAware ⭐⭐⭐⭐⭐

Spring

Needs

To Know

```
Current User
```

We Implement

```
AuditorAware<T>
```

---

# Example

```java
@Component
public class AuditorConfig
implements AuditorAware<String>{

@Override
public Optional<String>

getCurrentAuditor(){

return Optional.of("Admin");

}

}
```

Real Projects

Usually

Return

```
Logged In User
```

from

Spring Security.

---

# Enable Auditor

```java
@EnableJpaAuditing(
auditorAwareRef="auditorConfig"
)
```

Now

```
CreatedBy

UpdatedBy
```

Automatically

Works.

---

# Base Entity Pattern ⭐⭐⭐⭐⭐

Instead of

Writing

Audit Fields

Everywhere,

Create

```
BaseEntity
```

---

# Example

```java
@MappedSuperclass
@EntityListeners(AuditingEntityListener.class)
public abstract class BaseEntity {

    @CreatedDate
    private LocalDateTime createdAt;

    @LastModifiedDate
    private LocalDateTime updatedAt;

    @CreatedBy
    private String createdBy;

    @LastModifiedBy
    private String updatedBy;

}
```

Every Entity

Extends

```
BaseEntity
```

---

# Example

```java
@Entity
public class Product

extends BaseEntity{

}
```

Very Common

Industry Pattern.

---

# Soft Delete Integration ⭐⭐⭐⭐⭐

Many Companies

Never

Delete

Rows.

Instead

```
deleted=true
```

Example

```
id

name

deleted
```

Instead Of

DELETE

Use

UPDATE.

Auditing

Can Also Store

```
deletedBy

deletedAt
```

---

# Internal Flow

```
Controller

↓

Service

↓

Repository

↓

Auditing Listener

↓

Fill Audit Fields

↓

Hibernate

↓

Database
```

---

# Advantages

✔ Automatic Tracking

✔ No Manual Coding

✔ Useful For Compliance

✔ Easy Debugging

✔ Enterprise Standard

---

# Disadvantages

❌ Small Additional Columns

❌ Requires Proper Configuration

❌ Current User Logic Needed For CreatedBy/UpdatedBy

---

# Best Practices

✔ Use BaseEntity.

✔ Always enable auditing.

✔ Use Spring Security with AuditorAware.

✔ Never manually update audit fields.

✔ Store timestamps in UTC if your application spans multiple time zones.

---

# Common Mistakes

❌ Forgetting `@EnableJpaAuditing`.

❌ Forgetting `@EntityListeners`.

❌ Returning a hardcoded user in production.

❌ Updating `createdAt` manually.

❌ Duplicating audit fields in every entity instead of using inheritance.

---

# Interview Questions

### Q1. What is Auditing?

Tracking

```
Created

Updated

User

Time
```

Automatically.

---

### Q2. Which annotation stores creation time?

```
@CreatedDate
```

---

### Q3. Which annotation stores update time?

```
@LastModifiedDate
```

---

### Q4. Which annotation stores creator?

```
@CreatedBy
```

---

### Q5. Which annotation stores last modifier?

```
@LastModifiedBy
```

---

### Q6. Why is AuditorAware needed?

To tell Spring Data JPA who the current user is.

---

### Q7. Why use BaseEntity?

To avoid repeating audit fields in every entity.

---

### Q8. Does auditing work without @EnableJpaAuditing?

```
No
```

---

# Visualization

```
Entity

        │

        ▼

Auditing Listener

        │

        ▼

createdAt

updatedAt

createdBy

updatedBy

        │

        ▼

Database
```

---

# 📌 Summary

```
Auditing

↓

@EnableJpaAuditing

↓

EntityListener

↓

@CreatedDate

↓

@LastModifiedDate

↓

@CreatedBy

↓

@LastModifiedBy

↓

AuditorAware

↓

BaseEntity

↓

Enterprise Tracking
```