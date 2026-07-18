# 📚 Lecture 7 - HAVING Clause

---

# 🎯 What is HAVING?

HAVING is used to filter grouped data after GROUP BY.

Think like this

WHERE

↓

Filters Individual Rows

----------------------------

GROUP BY

↓

Creates Groups

----------------------------

HAVING

↓

Filters Groups

---

# 🤔 Why Do We Need HAVING?

Employee Table

+----+--------+------------+--------+
| id | name   | department | salary |
+----+--------+------------+--------+
| 1  | Vijay  | IT         | 40000  |
| 2  | Rahul  | HR         | 35000  |
| 3  | Aman   | IT         | 50000  |
| 4  | Neha   | HR         | 45000  |
| 5  | Karan  | IT         | 60000  |
+----+--------+------------+--------+

Question

Show only departments whose average salary is greater than 45000.

WHERE cannot solve this.

Because AVG() is calculated AFTER grouping.

HAVING solves this problem.

---

# Syntax

```sql
SELECT column_name,
       AGGREGATE_FUNCTION(column)
FROM table_name
GROUP BY column_name
HAVING condition;
```

---

# Example 1

Departments having more than 2 employees.

```sql
SELECT department,
COUNT(*) AS total_employees
FROM employee
GROUP BY department
HAVING COUNT(*) > 2;
```

Output

| Department | Employees |
|------------|----------:|
| IT | 3 |

---

# Example 2

Departments with average salary greater than 45000.

```sql
SELECT department,
AVG(salary) AS average_salary
FROM employee
GROUP BY department
HAVING AVG(salary) > 45000;
```

Output

| Department | Average Salary |
|------------|---------------:|
| IT | 50000 |

---

# Example 3

Departments where total salary exceeds 100000.

```sql
SELECT department,
SUM(salary) AS total_salary
FROM employee
GROUP BY department
HAVING SUM(salary) > 100000;
```

---

# Example 4

Departments where highest salary is above 55000.

```sql
SELECT department,
MAX(salary)
FROM employee
GROUP BY department
HAVING MAX(salary) > 55000;
```

---

# Example 5

Departments where minimum salary is below 40000.

```sql
SELECT department,
MIN(salary)
FROM employee
GROUP BY department
HAVING MIN(salary) < 40000;
```

---

# 🧠 Internal Working

Employee Table

↓

WHERE

↓

(Removes unwanted rows)

↓

GROUP BY

↓

Creates Groups

↓

Aggregate Functions

↓

HAVING

↓

Removes unwanted Groups

↓

Final Result

---

# WHERE vs HAVING

| WHERE | HAVING |
|--------|---------|
| Filters rows | Filters groups |
| Executes before GROUP BY | Executes after GROUP BY |
| Cannot use aggregate functions | Can use aggregate functions |
| Faster | Slightly slower |

---

# Example

Find departments where average salary is above 45000.

❌ Wrong

```sql
SELECT department,
AVG(salary)
FROM employee
WHERE AVG(salary) > 45000
GROUP BY department;
```

Reason

WHERE cannot use AVG().

---

✔ Correct

```sql
SELECT department,
AVG(salary)
FROM employee
GROUP BY department
HAVING AVG(salary) > 45000;
```

---

# WHERE + HAVING Together

Question

Show departments with average salary above 45000, but consider only employees earning more than 30000.

```sql
SELECT department,
AVG(salary)
FROM employee
WHERE salary > 30000
GROUP BY department
HAVING AVG(salary) > 45000;
```

Working

WHERE

↓

Removes salary <=30000

↓

GROUP BY

↓

AVG()

↓

HAVING

↓

Final Result

---

# SQL Execution Order ⭐⭐⭐⭐⭐

This is one of the most asked interview questions.

SQL Query

```sql
SELECT department,
AVG(salary)
FROM employee
WHERE salary > 30000
GROUP BY department
HAVING AVG(salary) > 45000
ORDER BY department;
```

Actual Execution

```
1. FROM

↓

2. WHERE

↓

3. GROUP BY

↓

4. Aggregate Functions

↓

5. HAVING

↓

6. SELECT

↓

7. ORDER BY

↓

8. LIMIT
```

Important

SQL executes in this order,

NOT in the order we write the query.

---

# 🌍 Real World Examples

Amazon

↓

Categories with more than 100 products

↓

HAVING COUNT(*) >100

------------------------

School

↓

Classes whose average marks exceed 80

↓

HAVING AVG(marks)>80

------------------------

Hospital

↓

Doctors treating more than 50 patients

↓

HAVING COUNT(*)>50

------------------------

Bank

↓

Branches with total deposits above 10 Crores

↓

HAVING SUM(balance)>100000000

---

# ☕ Spring Boot Connection

Java

```java
@Query("""
SELECT e.department,
AVG(e.salary)
FROM Employee e
GROUP BY e.department
HAVING AVG(e.salary) > :salary
""")
List<Object[]> salaryReport(double salary);
```

Generated SQL

```sql
SELECT department,
AVG(salary)
FROM employee
GROUP BY department
HAVING AVG(salary)>45000;
```

---

# 💡 Best Practices

✔ Use WHERE to reduce rows before grouping.

✔ Use HAVING only for grouped conditions.

✔ Combine WHERE + GROUP BY + HAVING for efficient reports.

✔ Use aliases for readable output.

---

# ⚠ Common Mistakes

❌ Using aggregate functions inside WHERE.

Wrong

```sql
WHERE COUNT(*) > 5
```

Correct

```sql
HAVING COUNT(*) > 5
```

--------------------------

❌ Forgetting GROUP BY before HAVING.

Wrong

```sql
SELECT department
FROM employee
HAVING COUNT(*)>2;
```

Correct

```sql
SELECT department,
COUNT(*)
FROM employee
GROUP BY department
HAVING COUNT(*)>2;
```

---

# 🎯 Interview Questions

Q1. What is HAVING?

Q2. Difference between WHERE and HAVING?

Q3. Can HAVING be used without GROUP BY?

Q4. Why can't aggregate functions be used in WHERE?

Q5. What is the execution order of an SQL query?

Q6. Which executes first: WHERE or HAVING?

Q7. Can WHERE and HAVING be used together?

---

# 📌 Summary

WHERE

↓

Filters Rows

↓

GROUP BY

↓

Creates Groups

↓

Aggregate Functions

↓

HAVING

↓

Filters Groups

↓

ORDER BY

↓

LIMIT