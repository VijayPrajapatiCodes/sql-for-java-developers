# 📚 SQL SubQueries - Interview Questions

---

# ⭐ Introduction to SubQueries

## Q1. What is a SubQuery?

A SubQuery is a query written inside another SQL query.

It is also called an Inner Query or Nested Query.

---

## Q2. Which query executes first?

The Inner Query executes first.

Its result is then passed to the Outer Query.

---

## Q3. Where can SubQueries be used?

✔ WHERE

✔ SELECT

✔ FROM

✔ HAVING

✔ INSERT

✔ UPDATE

✔ DELETE

---

## Q4. Why do we use SubQueries?

To solve problems where one query depends on the result of another query.

---

## Q5. Can SubQueries return multiple columns?

Yes, but the outer query must be written to handle them correctly (for example, in row-value comparisons or derived tables).

---

# ⭐ Single Row SubQuery

## Q6. What is a Single Row SubQuery?

Returns exactly one row (typically one value).

---

## Q7. Which operators are used with Single Row SubQueries?

```
=

>

<

>=

<=

<>
```

---

## Q8. Which aggregate functions usually produce Single Row SubQueries?

MAX()

MIN()

AVG()

COUNT()

SUM()

---

## Q9. What happens if a Single Row SubQuery returns multiple rows?

Database Error

```
Subquery returns more than one row
```

---

## Q10. How can you fix it?

Use

```
IN
```

or rewrite the query.

---

# ⭐ Multiple Row SubQuery

## Q11. What is a Multiple Row SubQuery?

Returns more than one row.

---

## Q12. Which operators are used?

IN

NOT IN

ANY

ALL

---

## Q13. Why can't '=' be used?

Because '=' expects one value only.

---

## Q14. Difference between '=' and 'IN'?

'=' compares one value.

'IN' compares against multiple values.

---

## Q15. What does NOT IN do?

Returns rows whose values are not present in the subquery result.

---

# ⭐ Correlated SubQuery

## Q16. What is a Correlated SubQuery?

A subquery that depends on the outer query.

---

## Q17. Why is it called Correlated?

Because it references columns from the outer query.

---

## Q18. How many times does it execute?

Once for every row processed by the outer query.

---

## Q19. Is Correlated SubQuery slower?

It can be slower because it may execute repeatedly.

---

## Q20. Can it be replaced by JOIN?

Often yes.

Depends on the requirement.

---

# ⭐ Nested SubQuery

## Q21. What is a Nested SubQuery?

A SubQuery inside another SubQuery.

---

## Q22. Which query executes first?

The deepest SubQuery.

---

## Q23. How many levels can be nested?

SQL supports multiple levels, but the practical limit depends on the database engine and readability.

---

## Q24. Why should deep nesting be avoided?

Because it reduces readability and may affect performance.

---

# ⭐ EXISTS

## Q25. What is EXISTS?

Checks whether the subquery returns at least one row.

---

## Q26. Why do we use SELECT 1?

Because EXISTS only checks whether a row exists.

The selected value is ignored.

---

## Q27. Difference between EXISTS and IN?

EXISTS checks for row existence.

IN compares values.

---

## Q28. What is NOT EXISTS?

Returns rows for which no matching row exists.

---

## Q29. Which performs better on very large datasets?

Often EXISTS, but always verify using EXPLAIN because the optimizer may transform queries differently.

---

# ⭐ ANY & ALL

## Q30. What is ANY?

Condition must be TRUE for at least one value.

---

## Q31. What is ALL?

Condition must be TRUE for every value.

---

## Q32. Difference between ANY and ALL?

ANY

↓

One Match

ALL

↓

Every Match

---

## Q33. Difference between IN and ANY?

IN checks equality.

ANY works with comparison operators.

---

## Q34. Can ANY use '>'?

Yes.

---

## Q35. Can ALL use '<'?

Yes.

---

# ⭐ SubQuery vs JOIN

## Q36. Difference between JOIN and SubQuery?

JOIN combines tables.

SubQuery performs nested calculations or filtering.

---

## Q37. Which is usually faster?

JOIN.

Especially on multiple tables.

---

## Q38. Which is easier for filtering?

SubQuery.

---

## Q39. Which is easier for reports?

JOIN.

---

## Q40. Which is more common in Spring Boot?

Both.

JOIN is heavily used for entity relationships.

SubQueries are common for business rules and analytics.

---

# ⭐ Performance

## Q41. Why should indexes be added?

To improve query performance.

---

## Q42. Which tool should you use to analyze SQL performance?

```
EXPLAIN
```

---

## Q43. Which SubQuery is usually the slowest?

Correlated SubQuery.

---

## Q44. Why?

Because it may execute once for every outer row.

---

## Q45. Should you always replace SubQueries with JOIN?

No.

Choose the approach that is clearer and performs well for the use case.

---

# ⭐ Spring Boot

## Q46. Can JPQL use SubQueries?

Yes.

---

## Q47. Can Native SQL use SubQueries?

Yes.

---

## Q48. Where are SubQueries commonly used?

Filtering

Business Rules

Analytics

Reports

---

## Q49. Which annotation is used?

```
@Query
```

---

## Q50. Can Hibernate generate SubQueries?

Yes.

Depending on the JPQL/HQL written.

---

# ⭐ Frequently Asked Interview Questions

Q51. Explain Single Row SubQuery.

Q52. Explain Multiple Row SubQuery.

Q53. Explain Correlated SubQuery.

Q54. Explain Nested SubQuery.

Q55. Explain EXISTS.

Q56. Explain NOT EXISTS.

Q57. Explain ANY.

Q58. Explain ALL.

Q59. Difference between EXISTS and IN.

Q60. Difference between JOIN and SubQuery.

Q61. Why does '=' fail with multiple rows?

Q62. How do you optimize Correlated SubQueries?

Q63. Explain execution order of Nested SubQueries.

Q64. Explain execution order of Correlated SubQueries.

Q65. Which SubQuery type is most expensive?

Q66. What is the purpose of SELECT 1 inside EXISTS?

Q67. Which operators work with ANY and ALL?

Q68. Can SubQueries be used inside UPDATE and DELETE?

Q69. Which SQL clause most commonly contains SubQueries?

Q70. Give three real-world use cases of SubQueries.