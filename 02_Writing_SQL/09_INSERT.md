# 📚 Lecture 9 - INSERT INTO

---

# 🎯 What is INSERT INTO?

INSERT INTO is a DML (Data Manipulation Language) command.

It is used to insert new records into a table.

Without INSERT, a table remains empty.

---

# 🤔 Why Do We Need INSERT?

Suppose we created a Student table.

+----+------+-----+
| id | name | age |
+----+------+-----+

Currently,

No data exists.

To store student information, we use INSERT.

---

# 📖 Syntax (Method 1)

Insert values into all columns.

```sql
INSERT INTO table_name
VALUES(value1, value2, value3);
```

Example

```sql
INSERT INTO student
VALUES(1, 'Vijay', 21);
```

---

# 📖 Syntax (Method 2) ⭐ Recommended

Specify column names.

```sql
INSERT INTO table_name(column1, column2, column3)
VALUES(value1, value2, value3);
```

Example

```sql
INSERT INTO student(id, name, age)
VALUES(1, 'Vijay', 21);
```

This is the industry standard.

---

# 🌍 Real Life Example

Student Table

Before INSERT

+----+------+-----+
| id | name | age |
+----+------+-----+

Empty

Execute

```sql
INSERT INTO student(id, name, age)
VALUES(1, 'Vijay', 21);
```

After INSERT

+----+--------+-----+
| id | name   | age |
+----+--------+-----+
| 1  | Vijay  | 21  |
+----+--------+-----+

---

# 📝 Insert Multiple Records

```sql
INSERT INTO student(id, name, age)
VALUES
(1, 'Vijay', 21),
(2, 'Rahul', 22),
(3, 'Aman', 20);
```

Result

+----+--------+-----+
| id | name   | age |
+----+--------+-----+
| 1  | Vijay  | 21  |
| 2  | Rahul  | 22  |
| 3  | Aman   | 20  |
+----+--------+-----+

---

# 🧠 How AUTO_INCREMENT Works

Table

```sql
id INT AUTO_INCREMENT PRIMARY KEY
```

Insert

```sql
INSERT INTO student(name, age)
VALUES('Vijay', 21);
```

MySQL automatically generates

id = 1

Next INSERT

```sql
INSERT INTO student(name, age)
VALUES('Rahul', 22);
```

Automatically

id = 2

No need to manually provide IDs.

---

# 🏗 Internal Working

Application

↓

INSERT Query

↓

MySQL Server

↓

Checks Constraints

↓

Stores Record

↓

Success Message

---

# ☕ Spring Boot Connection

Java

```java
Student student = new Student();

student.setName("Vijay");
student.setAge(21);

studentRepository.save(student);
```

Hibernate internally generates

```sql
INSERT INTO student(name, age)
VALUES('Vijay', 21);
```

This is exactly what happens behind the scenes.

---

# 💡 Best Practices

✔ Always specify column names.

✔ Use AUTO_INCREMENT for IDs.

✔ Insert multiple rows in one query when possible.

✔ Validate data before inserting.

---

# ⚠ Common Mistakes

❌ Wrong number of values

```sql
INSERT INTO student
VALUES(1,'Vijay');
```

Error

Because the table expects three values.

--------------------

❌ Wrong Data Type

```sql
INSERT INTO student(age)
VALUES('Twenty');
```

INT cannot store text.

--------------------

❌ Duplicate PRIMARY KEY

```sql
INSERT INTO student(id,name)
VALUES(1,'Rahul');
```

If ID 1 already exists,

MySQL returns an error.

---

# 🎯 Interview Questions

Q1. What is INSERT INTO?

Q2. Which SQL category does INSERT belong to?

Q3. Why should we specify column names?

Q4. Can we insert multiple rows in one query?

Q5. How does AUTO_INCREMENT work?

---

# 📌 Summary

- INSERT INTO adds new records to a table.
- It belongs to DML.
- Always specify column names.
- AUTO_INCREMENT automatically generates IDs.
- Multiple records can be inserted in a single query.