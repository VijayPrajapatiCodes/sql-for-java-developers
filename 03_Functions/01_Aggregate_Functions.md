# 📚 Lecture 1 - Aggregate Functions

---

# 🎯 What are Aggregate Functions?

Aggregate Functions perform calculations on multiple rows and return a single result.

Instead of returning every row,

they summarize the data.

Example

Student Marks

80

70

90

85

↓

Average = 81.25

---

# 🤔 Why Do We Need Aggregate Functions?

Imagine an Employee table.

+----+--------+--------+
| id | name   | salary |
+----+--------+--------+
| 1  | Vijay  | 30000  |
| 2  | Rahul  | 40000  |
| 3  | Aman   | 50000  |
| 4  | Neha   | 60000  |
+----+--------+--------+

Questions

How many employees?

Highest Salary?

Lowest Salary?

Average Salary?

Total Salary?

Aggregate Functions answer these questions.

---

# Types of Aggregate Functions

✔ COUNT()

✔ SUM()

✔ AVG()

✔ MIN()

✔ MAX()

---

# COUNT()

Counts rows.

Syntax

```sql
SELECT COUNT(*)
FROM employee;
```

Output

```
4
```

---

Count only Salary values

```sql
SELECT COUNT(salary)
FROM employee;
```

---

# SUM()

Returns total.

```sql
SELECT SUM(salary)
FROM employee;
```

Output

```
180000
```

---

# AVG()

Returns average.

```sql
SELECT AVG(salary)
FROM employee;
```

Output

```
45000
```

---

# MIN()

Returns smallest value.

```sql
SELECT MIN(salary)
FROM employee;
```

Output

```
30000
```

---

# MAX()

Returns largest value.

```sql
SELECT MAX(salary)
FROM employee;
```

Output

```
60000
```

---

# 🌍 Real Life Examples

Bank

↓

Total Balance

↓

SUM()

-------------------

School

↓

Average Marks

↓

AVG()

-------------------

HR Portal

↓

Highest Salary

↓

MAX()

-------------------

E-commerce

↓

Total Products

↓

COUNT()

---

# 🏗 Internal Working

Employee Table

↓

Aggregate Function

↓

Reads all matching rows

↓

Performs calculation

↓

Returns one value

---

# ☕ Spring Boot Connection

Java

```java
public interface EmployeeRepository
extends JpaRepository<Employee,Integer>{

    @Query("""
        SELECT AVG(e.salary)
        FROM Employee e
    """)
    Double getAverageSalary();

}
```

Generated SQL

```sql
SELECT AVG(salary)
FROM employee;
```

---

# 💡 Best Practices

✔ Use Aggregate Functions for reports.

✔ Combine them with WHERE.

✔ Learn GROUP BY next to unlock their full power.

---

# ⚠ Common Mistakes

❌ Assuming COUNT(column) and COUNT(*) are always the same.

COUNT(*)

Counts all rows.

COUNT(column)

Counts only non-NULL values.

--------------------

❌ Using AVG on VARCHAR.

AVG works only with numeric values.

---

# 🎯 Interview Questions

Q1. What are Aggregate Functions?

Q2. Difference between COUNT(*) and COUNT(column)?

Q3. Which function finds the highest salary?

Q4. Which function calculates the average?

Q5. Which function returns the total?

---

# 📌 Summary

COUNT()

Counts rows.

SUM()

Calculates total.

AVG()

Calculates average.

MIN()

Returns minimum value.

MAX()

Returns maximum value.