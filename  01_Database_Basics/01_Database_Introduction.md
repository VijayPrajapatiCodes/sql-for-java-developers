# Lecture 1 - Database Introduction

## What is a Database?

A database is an organized collection of related data that stores information permanently. It allows users to store, retrieve, update, and manage data efficiently.

Simple Definition:
A database is a digital storage system where data is stored permanently.

---

## Why Do We Need a Database?

Java objects are stored in RAM.

RAM is temporary memory.

When the application stops, all objects stored in RAM are lost.

A database stores data permanently so that it is available even after restarting the application.

---

## Real Life Examples

Amazon Database:
- Users
- Products
- Orders
- Payments
- Cart

Instagram Database:
- Users
- Followers
- Posts
- Likes
- Comments

Swiggy Database:
- Restaurants
- Food Items
- Orders
- Delivery Partners

---

## RAM vs Database

RAM
- Temporary Storage
- Very Fast
- Data is lost after application closes

Database
- Permanent Storage
- Data remains safe
- Supports searching, updating and security

---

## Java Object vs Database

Java

Student Object

↓

Database

Student Table

↓

Student Row

One Java Object becomes one Row in the Database.

---

## Backend Flow

User

↓

Frontend

↓

Spring Boot

↓

Java Object

↓

SQL Query

↓

Database

↓

Data Stored Permanently

---

## Key Points

- Database stores data permanently.
- Database is used by almost every application.
- Java objects are temporary.
- Spring Boot communicates with the database using SQL.