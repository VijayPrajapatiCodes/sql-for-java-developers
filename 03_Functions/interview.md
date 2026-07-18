# 📚 SQL Functions - Interview Questions

---

# ⭐ Aggregate Functions

## Q1. What are Aggregate Functions?

Aggregate Functions perform calculations on multiple rows and return a single value.

Examples

COUNT()

SUM()

AVG()

MIN()

MAX()

---

## Q2. Difference between COUNT(*) and COUNT(column)?

COUNT(*)

Counts all rows.

COUNT(column)

Counts only non-NULL values.

---

## Q3. Which function returns total salary?

SUM()

---

## Q4. Which function returns average salary?

AVG()

---

## Q5. Which function returns highest salary?

MAX()

---

## Q6. Which function returns lowest salary?

MIN()

---

# ⭐ String Functions

## Q7. What does UPPER() do?

Converts text into uppercase.

---

## Q8. Difference between UPPER() and LOWER()?

UPPER()

Converts text to uppercase.

LOWER()

Converts text to lowercase.

---

## Q9. What does LENGTH() return?

Number of characters.

---

## Q10. What is CONCAT()?

Joins multiple strings.

---

## Q11. What does SUBSTRING() do?

Extracts part of a string.

---

## Q12. What does TRIM() do?

Removes leading and trailing spaces.

---

## Q13. What is REPLACE() used for?

Replaces one string with another.

---

# ⭐ Date Functions

## Q14. Difference between CURDATE() and NOW()?

CURDATE()

Current Date

NOW()

Current Date + Time

---

## Q15. What does CURTIME() return?

Current Time.

---

## Q16. How do you extract year from a date?

YEAR()

---

## Q17. How do you find difference between two dates?

DATEDIFF()

---

## Q18. Difference between DATE_ADD() and DATE_SUB()?

DATE_ADD()

Adds interval.

DATE_SUB()

Subtracts interval.

---

# ⭐ Numeric Functions

## Q19. What does ROUND() do?

Rounds decimal values.

---

## Q20. Difference between CEIL() and FLOOR()?

CEIL()

Next higher integer.

FLOOR()

Previous lower integer.

---

## Q21. What does ABS() return?

Positive value.

---

## Q22. What is MOD()?

Returns remainder after division.

---

## Q23. What is POWER()?

Calculates exponent.

---

## Q24. What is SQRT()?

Returns square root.

---

## Q25. What is RAND()?

Generates random number.

---

# ⭐ NULL Functions

## Q26. What is NULL?

Unknown or missing value.

---

## Q27. Difference between NULL and 0?

NULL

Unknown.

0

Actual numeric value.

---

## Q28. Difference between NULL and Empty String?

NULL

No value.

Empty String

Value exists but empty.

---

## Q29. Why can't NULL be compared using '='?

Because NULL represents an unknown value.

Use

IS NULL

or

IS NOT NULL

---

## Q30. Difference between IFNULL() and COALESCE()?

IFNULL()

Checks only two values.

COALESCE()

Checks multiple values.

---

## Q31. What does NULLIF() do?

Returns NULL if both values are equal.

---

# ⭐ GROUP BY

## Q32. What is GROUP BY?

Creates groups of rows having the same value.

---

## Q33. Why is GROUP BY used?

To perform aggregate calculations on each group.

---

## Q34. Can GROUP BY work without Aggregate Functions?

Yes.

But it is mostly used with Aggregate Functions.

---

## Q35. Which functions are commonly used with GROUP BY?

COUNT()

SUM()

AVG()

MIN()

MAX()

---

## Q36. Why can't we select non-grouped columns?

Because SQL cannot determine which value to return from the group.

---

# ⭐ HAVING

## Q37. What is HAVING?

Filters grouped data.

---

## Q38. Difference between WHERE and HAVING?

WHERE

Filters rows.

HAVING

Filters groups.

---

## Q39. Can Aggregate Functions be used inside WHERE?

No.

Use HAVING.

---

## Q40. Which executes first?

WHERE

↓

GROUP BY

↓

HAVING

---

## Q41. Can WHERE and HAVING be used together?

Yes.

WHERE filters rows.

HAVING filters groups.

---

# ⭐ SQL Execution Order

## Q42. What is the execution order of SQL?

FROM

↓

WHERE

↓

GROUP BY

↓

Aggregate Functions

↓

HAVING

↓

SELECT

↓

ORDER BY

↓

LIMIT

---

# ⭐ Java Backend Interview

## Q43. Why are Aggregate Functions preferred over Java loops?

Database engines are optimized for calculations, reducing memory usage and improving performance.

---

## Q44. Which SQL function is commonly used for dashboards?

GROUP BY + Aggregate Functions.

---

## Q45. Which SQL function is commonly used for reports?

SUM()

AVG()

COUNT()

GROUP BY

HAVING

---

## Q46. Which SQL function is commonly used to handle missing values?

COALESCE()

IFNULL()

---

## Q47. Why should reports use GROUP BY instead of Java Streams?

Database grouping is faster and reduces data transferred to the application.

---

## Q48. Why should filtering be done in SQL instead of Java?

It reduces unnecessary data transfer and improves performance.

---

## ⭐ Most Asked Interview Questions

Q49. Difference between COUNT(*) and COUNT(column)?

Q50. Difference between WHERE and HAVING?

Q51. Difference between CURDATE() and NOW()?

Q52. Difference between CEIL() and FLOOR()?

Q53. Difference between IFNULL() and COALESCE()?

Q54. Difference between GROUP BY and ORDER BY?

Q55. Explain SQL Execution Order.

Q56. Can HAVING be used without GROUP BY?

Q57. Why can't Aggregate Functions be used inside WHERE?

Q58. What are Aggregate Functions?

Q59. What is GROUP BY?

Q60. What is HAVING?