# 📚 SQL Writing - Interview Questions

---

# 📌 Lecture 1 - CREATE DATABASE

## Q1. What is CREATE DATABASE?

CREATE DATABASE is a DDL command used to create a new database in MySQL.

---

## Q2. Which SQL category does CREATE DATABASE belong to?

DDL (Data Definition Language).

---

## Q3. Can two databases have the same name?

No.

Every database name must be unique.

---

## Q4. What happens if we create an existing database?

MySQL throws an error.

To avoid this:

```sql
CREATE DATABASE IF NOT EXISTS college_db;
```

---

# 📌 Lecture 2 - SHOW DATABASES

## Q5. What is SHOW DATABASES?

It displays all databases present in the MySQL Server.

---

## Q6. Does SHOW DATABASES display tables?

No.

It only displays database names.

---

## Q7. Why do developers use SHOW DATABASES?

To verify whether a database exists.

---

# 📌 Lecture 3 - USE DATABASE

## Q8. What is USE command?

It selects the active database.

---

## Q9. Why is USE required?

Without selecting a database, SQL operations like CREATE TABLE may fail.

---

## Q10. Does Spring Boot use the USE command?

No.

Spring Boot selects the database automatically using:

spring.datasource.url

---

# 📌 Lecture 4 - CREATE TABLE

## Q11. What is CREATE TABLE?

It creates a new table inside a database.

---

## Q12. Difference between Database and Table?

Database stores tables.

Table stores records.

---

## Q13. What are Rows?

Rows represent records.

---

## Q14. What are Columns?

Columns represent attributes (fields).

---

## Q15. Which SQL category does CREATE TABLE belong to?

DDL.

---

# 📌 Lecture 5 - Data Types

## Q16. What is a Data Type?

A Data Type defines what type of data a column can store.

---

## Q17. Difference between CHAR and VARCHAR?

CHAR

Fixed Length.

VARCHAR

Variable Length.

---

## Q18. Why is DECIMAL used for salary?

Because DECIMAL stores exact decimal values without floating-point precision errors.

---

## Q19. Difference between DATE and DATETIME?

DATE

Stores only date.

DATETIME

Stores both date and time.

---

## Q20. Which datatype is used for boolean values?

BOOLEAN.

---

# 📌 Lecture 6 - Constraints

## Q21. What is PRIMARY KEY?

Uniquely identifies every row.

---

## Q22. Can PRIMARY KEY contain NULL?

No.

---

## Q23. Difference between PRIMARY KEY and UNIQUE?

PRIMARY KEY

- Only one per table
- Cannot contain NULL

UNIQUE

- Multiple UNIQUE constraints allowed
- Can contain NULL (MySQL behavior depends on configuration/version)

---

## Q24. Why is AUTO_INCREMENT used?

To automatically generate unique IDs.

---

## Q25. Difference between NOT NULL and DEFAULT?

NOT NULL

Field is mandatory.

DEFAULT

Provides a value when no value is supplied.

---

## Q26. What is CHECK Constraint?

It validates data before insertion or update.

Example

```sql
CHECK(age >= 18)
```

---

# 📌 Lecture 7 - SHOW TABLES

## Q27. What is SHOW TABLES?

Displays all tables in the selected database.

---

## Q28. Does SHOW TABLES display records?

No.

Only table names.

---

## Q29. Why must we select a database before SHOW TABLES?

Because SHOW TABLES works only on the currently selected database.

---

# 📌 Lecture 8 - DESCRIBE

## Q30. What is DESCRIBE?

Shows the structure of a table.

---

## Q31. Difference between DESC and DESCRIBE?

No difference.

DESC is the short form.

---

## Q32. Does DESCRIBE display table data?

No.

It displays only the table structure.

---

## Q33. What information does DESCRIBE show?

- Column Name
- Data Type
- NULL
- Key
- Default
- Extra

---

## Q34. What does PRI mean?

Primary Key.

---

## Q35. What does UNI mean?

Unique Key.

---

## Q36. What does AUTO_INCREMENT appear under?

Extra column.

---

# 📌 Lecture 9 - INSERT

## Q37. What is INSERT?

Used to insert records into a table.

---

## Q38. Which SQL category does INSERT belong to?

DML (Data Manipulation Language).

---

## Q39. Can we insert multiple rows in one query?

Yes.

---

## Q40. Why should we specify column names while inserting?

It improves readability and prevents errors if the table structure changes.

---

## Q41. What happens if we insert duplicate PRIMARY KEY values?

MySQL throws an error.

---

# 📌 Lecture 10 - SELECT

## Q42. What is SELECT?

Used to retrieve data from tables.

---

## Q43. Which SQL category does SELECT belong to?

DQL (Data Query Language).

---

## Q44. Difference between SELECT * and SELECT name?

SELECT *

Returns all columns.

SELECT name

Returns only the name column.

---

## Q45. What is DISTINCT?

Removes duplicate values.

---

## Q46. What is Alias?

A temporary name for a column or table.

---

## Q47. Why should SELECT * be avoided in production?

Because it fetches unnecessary columns, increasing memory usage and network traffic.

---

# 📌 Lecture 11 - WHERE

## Q48. What is WHERE?

Filters records based on a condition.

---

## Q49. Difference between WHERE and HAVING?

WHERE filters rows before grouping.

HAVING filters groups after GROUP BY.

---

## Q50. Difference between = and LIKE?

=

Exact match.

LIKE

Pattern matching.

---

## Q51. Difference between IN and OR?

IN is a cleaner way to compare one column against multiple values.

---

## Q52. Why can't we compare NULL using '='?

Because NULL represents an unknown value.

Use:

IS NULL

or

IS NOT NULL

---

# 📌 Lecture 12 - ORDER BY

## Q53. What is ORDER BY?

Sorts query results.

---

## Q54. Difference between ASC and DESC?

ASC

Ascending.

DESC

Descending.

---

## Q55. Can ORDER BY sort multiple columns?

Yes.

---

## Q56. Does SQL guarantee record order without ORDER BY?

No.

---

# 📌 Lecture 13 - LIMIT & OFFSET

## Q57. What is LIMIT?

Restricts the number of rows returned.

---

## Q58. What is OFFSET?

Skips a specified number of rows before returning data.

---

## Q59. Why should LIMIT be used with ORDER BY?

To ensure consistent and predictable pagination.

---

## Q60. What is Pagination?

Fetching data page by page instead of loading all records at once.

---

## Q61. How does Spring Boot implement Pagination?

Using Pageable and PageRequest.

---

# ⭐ Frequently Asked SQL Interview Questions

## Q62. Difference between DDL, DML and DQL?

DDL

Structure

Example

CREATE

ALTER

DROP

-----------------

DML

Data Manipulation

INSERT

UPDATE

DELETE

-----------------

DQL

Read Data

SELECT

---

## Q63. Which SQL command is executed most frequently in backend applications?

SELECT.

---

## Q64. Which command is used to fetch only unique values?

DISTINCT.

---

## Q65. Which command inserts data into a table?

INSERT.

---

## Q66. Which command sorts records?

ORDER BY.

---

## Q67. Which clause filters records?

WHERE.

---

## Q68. Which command displays table structure?

DESC or DESCRIBE.

---

## Q69. Which command displays all tables?

SHOW TABLES.

---

## Q70. Which command displays all databases?

SHOW DATABASES.

---

# 🎯 Java Backend Interview Round

## Q71. Which SQL query does Spring Boot's save() generate?

INSERT INTO

---

## Q72. Which SQL query does findAll() generate?

SELECT *

---

## Q73. Which SQL query does findByName() generate?

SELECT * FROM table WHERE name = ?

---

## Q74. Why should backend developers avoid SELECT *?

To improve performance by fetching only required columns.

---

## Q75. Why is AUTO_INCREMENT preferred for IDs?

It automatically generates unique primary keys, reducing the risk of duplicate IDs and simplifying inserts.