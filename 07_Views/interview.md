# SQL Views - Interview Questions & Answers

---

# 🟢 Beginner Level

## Q1. What is a View?

A View is a virtual table created using one or more SQL queries.

It does not store data.

It stores only the SQL statement.

---

## Q2. Why do we use Views?

To

- Simplify complex queries
- Hide sensitive columns
- Improve security
- Reuse SQL
- Generate reports

---

## Q3. Does a View store data?

No.

Normal Views only store the SQL query.

Whenever accessed,

the database executes the stored query.

---

## Q4. What is a Virtual Table?

A View behaves like a table

but does not physically store data.

Therefore,

it is called a Virtual Table.

---

## Q5. Can we query a View like a table?

Yes.

```sql
SELECT *
FROM employee_view;
```

---

## Q6. Can a View be created from multiple tables?

Yes.

Using JOIN.

---

## Q7. Can Views contain WHERE clause?

Yes.

Example

```sql
CREATE VIEW it_employees AS
SELECT *
FROM employee
WHERE department='IT';
```

---

## Q8. Can Views contain GROUP BY?

Yes.

But such Views are generally read-only.

---

## Q9. Which command creates a View?

```sql
CREATE VIEW
```

---

## Q10. Which command removes a View?

```sql
DROP VIEW
```

---

# 🟡 Intermediate Level

## Q11. Difference between Table and View?

| Table | View |
|--------|------|
| Stores Data | Stores SQL |
| Physical Object | Virtual Object |
| Full CRUD | Limited CRUD |

---

## Q12. Difference between View and Materialized View?

| View | Materialized View |
|------|-------------------|
| Stores Query | Stores Result |
| Always Latest | Needs Refresh |
| Slower | Faster |

---

## Q13. Can we UPDATE a View?

Yes.

Only if the View is updateable.

---

## Q14. Which Views are NOT updateable?

- GROUP BY
- DISTINCT
- Aggregate Functions
- UNION
- Many complex JOIN Views

---

## Q15. What is WITH CHECK OPTION?

It ensures that updated or inserted rows still satisfy the View's WHERE condition.

---

## Q16. Why use Views for security?

Views expose only required columns and rows.

Sensitive information remains hidden.

---

## Q17. Can Views improve performance?

Normally,

No.

A normal View executes the query every time.

Materialized Views (or summary tables in MySQL) improve reporting performance.

---

## Q18. Can we create indexes on Views?

In MySQL,

No.

Indexes are created on base tables.

(Some databases support indexed/materialized views with restrictions.)

---

## Q19. How do you display the SQL used to create a View?

```sql
SHOW CREATE VIEW employee_view;
```

---

## Q20. What happens if the base table changes?

The View automatically reflects the latest data.

---

# 🔵 Advanced Level

## Q21. What is SQL SECURITY DEFINER?

The View executes using the privileges of the View creator.

---

## Q22. What is SQL SECURITY INVOKER?

The View executes using the privileges of the current user.

---

## Q23. What is Column-Level Security?

Showing only selected columns through a View.

---

## Q24. What is Row-Level Security?

Restricting rows using a WHERE condition.

---

## Q25. Why should passwords never be included in a View?

To prevent accidental exposure of sensitive information.

---

## Q26. Can INSERT be performed through a View?

Yes,

if the View is updateable.

---

## Q27. Can DELETE be performed through a View?

Yes,

if the View is updateable.

---

## Q28. Why are aggregate Views read-only?

Because aggregated values do not represent individual table rows.

---

## Q29. Why are Views useful in reporting?

They hide complex JOINs and provide reusable queries.

---

## Q30. What are the disadvantages of Views?

- Complex Views may be slow.
- Some Views are read-only.
- Too many nested Views become difficult to maintain.

---

# 🔴 Spring Boot Questions

## Q31. Can Spring Boot map an Entity to a View?

Yes.

```java
@Entity
@Table(name="employee_view")
```

---

## Q32. Does JPA know whether it is a View or a Table?

No.

JPA maps to the database object by name.

The database enforces the behavior.

---

## Q33. Can Repository.findAll() work with a View?

Yes.

Exactly like a table.

---

## Q34. Can Repository.save() work with a View?

Only if the View is updateable.

---

## Q35. Why are Views useful in Spring Boot?

- Cleaner repositories
- Better security
- Simpler reporting
- Reduced SQL duplication

---

# 🟣 Scenario-Based Questions

## Q36.

Employee salary should not be visible.

What will you do?

**Answer:** Create a View excluding the `salary` column.

---

## Q37.

Managers should only see employees from their department.

**Answer:** Create department-specific Views using a `WHERE` clause or implement row-level filtering.

---

## Q38.

A dashboard query takes 20 seconds.

How can you improve it?

**Answer:** Use a precomputed summary table (Materialized View concept in MySQL).

---

## Q39.

A reporting View uses `GROUP BY`.

Can you update it?

**Answer:** No.

---

## Q40.

Should applications expose base tables directly?

**Answer:** Prefer exposing Views or carefully designed APIs to reduce accidental data exposure.

---

# ⚫ Rapid Fire

41. View stores SQL? → Yes

42. View stores data? → No

43. Materialized View stores data? → Yes

44. CREATE VIEW? → Creates View

45. DROP VIEW? → Deletes View

46. SHOW CREATE VIEW? → Displays SQL definition

47. GROUP BY View updateable? → No

48. DISTINCT View updateable? → No

49. Aggregate View updateable? → No

50. SQL SECURITY DEFINER? → Uses creator's privileges

51. SQL SECURITY INVOKER? → Uses current user's privileges

52. View useful for security? → Yes

53. View useful for reporting? → Yes

54. View useful for dashboards? → Yes

55. Materialized View faster? → Yes

56. MySQL supports native Materialized Views? → No

57. Summary Table used in MySQL? → Yes

58. View reflects latest data? → Yes

59. WITH CHECK OPTION? → Prevents invalid updates

60. Can a View use JOIN? → Yes

---

# 🏆 FAANG-Level Questions

### Q61.

When would you choose a View instead of a Table?

**Answer:** When the goal is to simplify complex queries, enforce security, or present filtered data without duplicating storage.

---

### Q62.

How would you design a reporting layer for an e-commerce application?

**Answer:**

- Base Tables → Orders, Customers, Products
- Views → Business-friendly reusable queries
- Summary Tables → Daily/Monthly reports
- Spring Boot → Read from Views/Summary Tables

---

### Q63.

How do Views improve maintainability?

**Answer:** Centralize SQL logic. If a query changes, update the View instead of changing the query in multiple applications.

---

### Q64.

Can Views replace database permissions?

**Answer:** No.

Views complement security but should be combined with proper database privileges and role management.

---

### Q65.

What is the biggest misconception about Views?

**Answer:** Thinking that normal Views store data. They do not; they only store the SQL definition.

---

# 🎯 Quick Revision

✔ View = Virtual Table

✔ Stores SQL Query

✔ No Physical Data

✔ Can JOIN Multiple Tables

✔ Better Security

✔ Simplifies Complex Queries

✔ Reporting Friendly

✔ Some Views are Updateable

✔ GROUP BY Views are Read-Only

✔ WITH CHECK OPTION validates updates

✔ MySQL has no native Materialized Views

✔ Use Summary Tables for fast reporting