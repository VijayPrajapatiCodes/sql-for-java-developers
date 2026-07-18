# 📚 SQL JOINS - Interview Questions

---

# ⭐ Introduction to JOINS

## Q1. What is a JOIN?

JOIN is used to combine rows from two or more tables based on a related column.

---

## Q2. Why do we use JOIN?

To retrieve related data stored in different tables.

---

## Q3. What is a common column?

A column used to establish the relationship between two tables.

Example

employee.department_id

↓

department.department_id

---

## Q4. Why are databases divided into multiple tables?

To reduce redundancy and improve normalization.

---

## Q5. What is the ON clause?

It defines the matching condition between tables.

---

# ⭐ INNER JOIN

## Q6. What is INNER JOIN?

Returns only matching rows from both tables.

---

## Q7. What happens to unmatched rows?

They are ignored.

---

## Q8. Difference between JOIN and INNER JOIN?

There is no difference.

JOIN means INNER JOIN by default.

---

## Q9. Which JOIN is most commonly used?

INNER JOIN.

---

## Q10. Give one real-world example of INNER JOIN.

Orders

↓

Customers

↓

Display customer details for each order.

---

# ⭐ LEFT JOIN

## Q11. What is LEFT JOIN?

Returns all rows from the left table and matching rows from the right table.

---

## Q12. What happens when no match exists?

Right table columns become NULL.

---

## Q13. How do you find unmatched rows using LEFT JOIN?

```sql
WHERE right_table.id IS NULL;
```

---

## Q14. Difference between INNER JOIN and LEFT JOIN?

INNER JOIN

Only matching rows.

LEFT JOIN

All left rows + matching right rows.

---

## Q15. Give one use case of LEFT JOIN.

Show all customers even if they have not placed any orders.

---

# ⭐ RIGHT JOIN

## Q16. What is RIGHT JOIN?

Returns all rows from the right table and matching rows from the left table.

---

## Q17. Which table always survives in RIGHT JOIN?

Right table.

---

## Q18. Is RIGHT JOIN commonly used?

Less than LEFT JOIN.

---

## Q19. Can RIGHT JOIN be replaced?

Yes.

By swapping table order and using LEFT JOIN.

---

## Q20. Why do developers prefer LEFT JOIN?

It is easier to read and more commonly used.

---

# ⭐ FULL OUTER JOIN

## Q21. What is FULL OUTER JOIN?

Returns all matching and unmatched rows from both tables.

---

## Q22. Does MySQL support FULL OUTER JOIN?

No.

---

## Q23. How do you implement FULL OUTER JOIN in MySQL?

LEFT JOIN

+

RIGHT JOIN

+

UNION

---

## Q24. Difference between UNION and UNION ALL?

UNION

Removes duplicates.

UNION ALL

Keeps duplicates.

---

# ⭐ CROSS JOIN

## Q25. What is CROSS JOIN?

Returns Cartesian Product.

---

## Q26. What is Cartesian Product?

Every row from first table combines with every row from second table.

---

## Q27. Formula for CROSS JOIN?

Rows = m × n

---

## Q28. Does CROSS JOIN require ON clause?

No.

---

## Q29. Why can CROSS JOIN be dangerous?

Because it may generate millions of rows.

---

# ⭐ SELF JOIN

## Q30. What is SELF JOIN?

Joining a table with itself.

---

## Q31. Does SQL have a SELF JOIN keyword?

No.

---

## Q32. Why are aliases mandatory?

To distinguish the same table used twice.

---

## Q33. Give examples of SELF JOIN.

Employee → Manager

Category → Parent Category

User → Referrer

---

## Q34. Which JOIN is usually used in SELF JOIN?

LEFT JOIN.

---

# ⭐ MULTI TABLE JOIN

## Q35. What is Multi Table JOIN?

Joining more than two tables.

---

## Q36. Can SQL join 5 or more tables?

Yes.

---

## Q37. Why are Multi Table JOINs common in industry?

Applications store data in normalized tables.

---

## Q38. What is the benefit of aliases?

Improves readability.

---

## Q39. Why should foreign keys be indexed?

To improve JOIN performance.

---

# ⭐ JOIN vs SUBQUERY

## Q40. Difference between JOIN and SUBQUERY?

JOIN combines tables.

SUBQUERY is a query inside another query.

---

## Q41. Which is generally faster?

JOIN.

---

## Q42. Which is better for reports?

JOIN.

---

## Q43. Which is better for nested filtering?

SUBQUERY.

---

## Q44. What is Correlated Subquery?

A subquery that executes once for every outer row.

---

# ⭐ Performance Questions

## Q45. Why should SELECT * be avoided?

Unnecessary columns reduce performance.

---

## Q46. Why should ON columns be indexed?

To speed up matching.

---

## Q47. What happens if ON clause is omitted?

Cartesian Product.

---

## Q48. Which JOIN is fastest?

Depends on indexes and data, but INNER JOIN is commonly the most efficient for matching rows.

---

## Q49. Which JOIN is used most in Spring Boot?

INNER JOIN

LEFT JOIN

---

## Q50. Which JOIN is used in dashboards?

JOIN + GROUP BY

---

# ⭐ Spring Boot Questions

## Q51. Which JPA annotation generates JOIN?

@ManyToOne

@OneToOne

@OneToMany

@ManyToMany

---

## Q52. Does Hibernate generate JOIN automatically?

Yes.

---

## Q53. Which query language is used?

JPQL

---

## Q54. Can Native SQL use JOIN?

Yes.

---

## Q55. Why is JOIN important in REST APIs?

To fetch related data in one query.

---

# ⭐ Most Asked Interview Questions

Q56. Explain INNER JOIN.

Q57. Explain LEFT JOIN.

Q58. Explain RIGHT JOIN.

Q59. Explain SELF JOIN.

Q60. Explain CROSS JOIN.

Q61. Difference between INNER and LEFT JOIN.

Q62. Difference between LEFT and RIGHT JOIN.

Q63. Difference between JOIN and SUBQUERY.

Q64. Explain FULL OUTER JOIN in MySQL.

Q65. Explain Cartesian Product.

Q66. What is a Foreign Key?

Q67. Why are indexes important in JOIN?

Q68. Explain Multi Table JOIN.

Q69. Explain SQL Execution during JOIN.

Q70. Which JOIN is used most in real projects?