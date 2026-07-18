# 📚 SQL Writing - Assignments

---

# 🟢 Level 1 - Basic (Warm-up)

## Task 1

Create a database named

```text
company_db
```

---

## Task 2

Create the following tables.

Employee

```text
id
name
salary
department
```

Student

```text
id
name
age
city
```

---

## Task 3

Display all databases.

---

## Task 4

Display all tables.

---

## Task 5

Describe both tables.

---

# 🟡 Level 2 - INSERT Practice

Insert the following students.

| Name | Age | City |
|------|----:|-------|
| Vijay |21|Lucknow|
| Rahul |22|Delhi|
| Aman |20|Lucknow|
| Rohit |23|Kanpur|
| Neha |21|Delhi|
| Priya |22|Lucknow|
| Karan |24|Agra|
| Mohit |20|Noida|
| Riya |19|Lucknow|
| Ankit |23|Delhi|

---

Insert Employees

| Name | Salary | Department |
|------|--------:|------------|
| Amit |30000|IT|
| Rahul |35000|HR|
| Mohit |50000|IT|
| Neha |45000|Sales|
| Karan |60000|IT|
| Priya |55000|HR|
| Riya |40000|Finance|
| Aman |70000|IT|

---

# 🟠 Level 3 - SELECT Practice

1.

```sql
Display all students.
```

---

2.

```sql
Display only student names.
```

---

3.

```sql
Display only name and city.
```

---

4.

```sql
Display age using alias Student_Age.
```

---

5.

```sql
Display unique cities.
```

---

6.

```sql
Display unique ages.
```

---

# 🔵 Level 4 - WHERE Practice

1.

Students from Lucknow.

---

2.

Students older than 21.

---

3.

Students younger than 22.

---

4.

Students whose age is between 20 and 22.

---

5.

Students from Delhi or Lucknow.

---

6.

Students NOT from Delhi.

---

7.

Students whose name starts with A.

---

8.

Students whose name ends with t.

---

9.

Students whose name contains "oh".

---

10.

Students whose city is NULL.

---

# 🟣 Level 5 - ORDER BY Practice

1.

Sort students by age ascending.

---

2.

Sort students by age descending.

---

3.

Sort students alphabetically.

---

4.

Sort students reverse alphabetically.

---

5.

Sort employees by salary descending.

---

6.

Sort employees by department and then salary descending.

---

# 🟤 Level 6 - LIMIT Practice

1.

Show first 5 students.

---

2.

Show first 3 employees.

---

3.

Show top 3 highest-paid employees.

---

4.

Show 2 youngest students.

---

5.

Show page 2 of students using LIMIT and OFFSET.

---

# 🔴 Level 7 - Mixed Queries

1.

Display all IT employees.

---

2.

Display employees with salary greater than 40000.

---

3.

Display employees earning between 30000 and 60000.

---

4.

Display employees sorted by salary.

---

5.

Display top 5 highest-paid employees.

---

6.

Display students from Lucknow sorted by age.

---

7.

Display students whose names start with R.

---

8.

Display employees whose department is IT or HR.

---

9.

Display employees whose salary is not 50000.

---

10.

Display first 3 students sorted by age.

---

# ⭐ Mini Project

Create a database

```text
college_management
```

Create tables

```text
Students

Courses

Teachers

Departments
```

Insert at least

- 20 Students
- 10 Teachers
- 8 Courses
- 5 Departments

Then perform

✔ SELECT

✔ WHERE

✔ ORDER BY

✔ LIMIT

✔ DISTINCT

✔ DESCRIBE

✔ SHOW TABLES

---

# 🎯 Challenge Round

Without looking at notes,

Write SQL for

1. Create Database

2. Create Table

3. Insert Data

4. Display Data

5. Display Specific Columns

6. Filter Records

7. Sort Records

8. Show Top 5 Records

9. Display Unique Cities

10. Describe Table

---

# 🏆 Industry Challenge

Suppose you are developing an E-Commerce Backend.

Tables

```text
Users

Products

Orders

Payments

Cart
```

Write SQL to

- Show latest products.
- Show top 10 expensive products.
- Show products cheaper than ₹500.
- Show products whose names start with "S".
- Show only product name and price.
- Show unique categories.
- Display second page with 20 products.