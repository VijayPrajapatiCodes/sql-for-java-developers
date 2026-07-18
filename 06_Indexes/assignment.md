# SQL Indexes - Assignments

---

# 🟢 Level 1 - Beginner (Basics)

## Concept Questions

1. What is an Index?
2. Why do databases use indexes?
3. What problem does an index solve?
4. What is a Full Table Scan?
5. What is an Index Scan?
6. What are the advantages of indexes?
7. What are the disadvantages of indexes?
8. Can indexes improve INSERT performance?
9. Why do indexes consume extra storage?
10. Which SQL command creates an index?

---

## SQL Practice

11. Create an Employee table.

12. Create an index on email.

13. Create an index on salary.

14. Display all indexes.

15. Drop an index.

16. Create an index on department_id.

17. Verify indexes using SHOW INDEX.

18. Insert sample data.

19. Search using indexed column.

20. Search using non-indexed column.

---

# 🟡 Level 2 - B+Tree

21. What is B+Tree?

22. Why does MySQL use B+Tree?

23. Difference between Binary Search Tree and B+Tree.

24. Explain node splitting.

25. Why is B+Tree balanced?

26. Why are range queries fast?

27. Explain leaf node links.

28. Draw a B+Tree with 15 values.

29. Draw node splitting.

30. Explain deletion in B+Tree.

31. Explain insertion in B+Tree.

32. Explain search path.

33. Why is tree height important?

34. Explain O(log n).

35. Explain disk I/O reduction.

---

# 🟡 Level 3 - Clustered Index

36. What is Clustered Index?

37. Why is PRIMARY KEY clustered in InnoDB?

38. Why only one clustered index?

39. Explain physical ordering.

40. Create table with PRIMARY KEY.

41. Verify clustered lookup.

42. Explain bookmark lookup.

43. Explain primary key lookup.

44. Compare clustered vs non-clustered.

45. Draw clustered index architecture.

---

# 🟡 Level 4 - Secondary Index

46. Create secondary index.

47. Search using email index.

48. Observe execution plan.

49. Explain secondary index.

50. Explain extra lookup.

51. Explain row locator.

52. Explain InnoDB behavior.

53. Compare secondary lookup cost.

54. Explain index traversal.

55. Draw lookup process.

---

# 🟡 Level 5 - Composite Index

56. Create index

(department_id,salary)

57. Test WHERE department_id.

58. Test WHERE department_id AND salary.

59. Test WHERE salary.

60. Explain Leftmost Prefix Rule.

61. Change column order.

62. Compare execution plans.

63. Explain column order importance.

64. Compare composite vs single indexes.

65. Design composite index for orders.

66. Design composite index for products.

67. Design composite index for students.

68. Design composite index for hospital.

69. Design composite index for banking.

70. Explain query optimization.

---

# 🟡 Level 6 - Unique Index

71. Create unique index.

72. Insert duplicate values.

73. Observe error.

74. Test NULL values.

75. Explain UNIQUE vs PRIMARY KEY.

76. Create composite unique index.

77. Verify uniqueness.

78. Explain authentication use case.

79. Explain email uniqueness.

80. Explain SKU uniqueness.

---

# 🟡 Level 7 - Covering Index

81. What is Covering Index?

82. Create covering index.

83. Verify Using index.

84. Compare normal index.

85. Explain Index Only Scan.

86. Create projection query.

87. Explain table lookup.

88. Compare I/O.

89. Explain storage overhead.

90. Draw execution flow.

---

# 🔵 Level 8 - EXPLAIN

91. Run EXPLAIN.

92. Explain id.

93. Explain select_type.

94. Explain type.

95. Explain key.

96. Explain possible_keys.

97. Explain rows.

98. Explain Extra.

99. Observe Using index.

100. Observe Using where.

101. Observe Using filesort.

102. Observe Using temporary.

103. Observe Full Table Scan.

104. Compare execution plans.

105. Optimize slow query.

---

# 🔵 Level 9 - Optimization

106. Index WHERE columns.

107. Index JOIN columns.

108. Index ORDER BY.

109. Index GROUP BY.

110. Remove duplicate indexes.

111. Explain over-indexing.

112. Explain cardinality.

113. Explain high cardinality.

114. Explain low cardinality.

115. Should Gender be indexed?

116. Why avoid LIKE '%abc'?

117. Why avoid UPPER(email)?

118. Explain maintenance cost.

119. Explain write overhead.

120. Create optimization checklist.

---

# 🔴 Spring Boot Level

121. Which repository needs unique index?

122. Which repository needs composite index?

123. Design indexes for Employee API.

124. Design indexes for Order API.

125. Design indexes for Product API.

126. Design indexes for User Login.

127. Design indexes for Search API.

128. Design indexes for Reports API.

129. Design indexes for Dashboard.

130. Explain how JPA uses indexes.

---

# 🟣 Real Project Questions

## Employee Management

131. Design all indexes.

132. Optimize search.

133. Optimize reports.

134. Optimize salary filter.

135. Optimize department report.

---

## Banking

136. Index account_number.

137. Index transaction_date.

138. Index customer_id.

139. Optimize balance lookup.

140. Optimize statements.

---

## E-Commerce

141. Product search.

142. Category filter.

143. Price filter.

144. Rating filter.

145. Inventory lookup.

---

## Hospital

146. Patient search.

147. Appointment lookup.

148. Doctor search.

149. Department filter.

150. Medical history search.

---

# ⚫ FAANG Challenge

151. Table contains

100 Million Rows.

Customer search takes

15 seconds.

How will you optimize?

---

152.

Product search uses

LIKE '%iphone%'

How will you improve it?

---

153.

Dashboard query joins

8 tables.

Execution time

18 seconds.

How will you optimize?

---

154.

Users table has

12 indexes.

INSERT became slow.

How will you solve it?

---

155.

Explain your complete indexing strategy for

Amazon

OR

Flipkart

OR

Instagram

OR

Banking Application

OR

Hospital ERP.

---

# 🏆 Final Challenge

Build indexes for a complete Employee Management System.

Requirements

✔ Login

✔ Search

✔ Reports

✔ Salary Filter

✔ Department Filter

✔ Pagination

✔ Dashboard

✔ Sorting

✔ Transactions

✔ Analytics

Explain

1. Which indexes will you create?

2. Why?

3. Composite indexes?

4. Unique indexes?

5. Covering indexes?

6. Expected performance improvements?

---

# 🎯 Congratulations 🎉

If you complete all these assignments, you will be comfortable with:

✅ Index Basics

✅ B+Tree

✅ Clustered Index

✅ Non-Clustered Index

✅ Composite Index

✅ Unique Index

✅ Covering Index

✅ EXPLAIN

✅ Query Optimization

✅ Spring Boot Performance

✅ Real-World Database Tuning

You are now ready to design indexing strategies for production-level applications.