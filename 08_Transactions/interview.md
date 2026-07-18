# 💼 SQL Transactions Interview Questions

---

# 🟢 Beginner Level

1. What is a Transaction?
2. Why do we use Transactions?
3. Explain Transaction with a Banking Example.
4. What are the characteristics of a Transaction?
5. What is the difference between a Transaction and a SQL Query?
6. Which command starts a transaction?
7. What is COMMIT?
8. What is ROLLBACK?
9. Can COMMIT be rolled back?
10. What happens if COMMIT is not executed?
11. What is Auto Commit?
12. How do you disable Auto Commit?
13. What is SAVEPOINT?
14. Why do we use SAVEPOINT?
15. Difference between COMMIT and ROLLBACK.
16. Difference between ROLLBACK and ROLLBACK TO SAVEPOINT.
17. What happens after COMMIT?
18. Can we create multiple SAVEPOINTS?
19. What does RELEASE SAVEPOINT do?
20. What is ACID?

---

# 🟡 Intermediate Level

21. Explain Atomicity with an example.
22. Explain Consistency with an example.
23. Explain Isolation with an example.
24. Explain Durability with an example.
25. What are Isolation Levels?
26. Name all Isolation Levels.
27. Which Isolation Level is default in MySQL?
28. What is Dirty Read?
29. What is Non-Repeatable Read?
30. What is Phantom Read?
31. Difference between Dirty Read and Non-Repeatable Read.
32. Difference between Non-Repeatable Read and Phantom Read.
33. Which Isolation Level prevents Dirty Read?
34. Which Isolation Level prevents Phantom Read?
35. What is Serializable Isolation?
36. Which Isolation Level provides the highest consistency?
37. Which Isolation Level gives the best performance?
38. Why is Repeatable Read MySQL's default?
39. What is transaction consistency?
40. What is transaction isolation?

---

# 🟠 Advanced Level

41. What is a Database Lock?
42. Why are Locks required?
43. Shared Lock vs Exclusive Lock.
44. Row Lock vs Table Lock.
45. Optimistic Locking vs Pessimistic Locking.
46. Explain @Version in JPA.
47. Explain @Lock annotation.
48. What is FOR UPDATE?
49. What is FOR SHARE?
50. What is Lost Update Problem?
51. What is Deadlock?
52. Why does Deadlock occur?
53. Explain the four Deadlock Conditions.
54. How does MySQL detect Deadlocks?
55. How can Deadlocks be prevented?
56. What is Starvation?
57. Difference between Deadlock and Starvation.
58. Why should transactions be short?
59. Why should locks be released quickly?
60. Explain concurrency control.

---

# 🔵 Spring Boot Transactions

61. What is @Transactional?
62. Which layer should use @Transactional?
63. What is the default propagation?
64. Explain all propagation types.
65. REQUIRED vs REQUIRES_NEW.
66. What is SUPPORTS propagation?
67. What is MANDATORY propagation?
68. What is NESTED propagation?
69. What is readOnly=true?
70. What is rollbackFor?
71. What is noRollbackFor?
72. What is timeout in @Transactional?
73. What is PlatformTransactionManager?
74. Why doesn't @Transactional work on private methods?
75. What is self-invocation problem?
76. Why does catching exceptions sometimes prevent rollback?
77. Default rollback rule in Spring Boot?
78. Which exceptions trigger rollback?
79. Which exceptions do not trigger rollback by default?
80. How does Spring perform COMMIT and ROLLBACK?

---

# 🔴 Scenario Based Questions

81. Design a Banking Money Transfer Transaction.
82. Design an ATM Withdrawal System.
83. Design an Online Shopping Checkout Transaction.
84. Design a Flight Booking Transaction.
85. Design a Railway Reservation Transaction.
86. Design a Wallet Transfer Transaction.
87. Design a Hospital Billing Transaction.
88. How would you prevent overselling of inventory?
89. How would you prevent duplicate payments?
90. How would you recover after a deadlock?
91. Which propagation would you use for Audit Logs?
92. Which isolation level would you choose for Banking?
93. Which locking strategy would you use in E-commerce?
94. Explain a transaction failure in production.
95. Explain a rollback scenario in payment gateways.

---

# 🔥 FAANG / Product Based

96. Explain ACID in detail.
97. Explain Transaction Lifecycle.
98. Explain MVCC (Multi-Version Concurrency Control).
99. Why is Serializable slow?
100. Explain transaction internals in Spring Boot.
101. How does Hibernate manage transactions?
102. Difference between Database Transaction and Distributed Transaction.
103. What is Two Phase Commit (2PC)?
104. What is Saga Pattern?
105. How would you scale transactions in Microservices?

---

# ⚡ Rapid Fire

106. START TRANSACTION
107. COMMIT
108. ROLLBACK
109. SAVEPOINT
110. RELEASE SAVEPOINT
111. Atomicity
112. Consistency
113. Isolation
114. Durability
115. Dirty Read
116. Non-Repeatable Read
117. Phantom Read
118. Shared Lock
119. Exclusive Lock
120. Deadlock

---

# 🎯 Quick Revision

✔ Transaction

✔ ACID

✔ COMMIT

✔ ROLLBACK

✔ SAVEPOINT

✔ Isolation Levels

✔ Locks

✔ Deadlock

✔ @Transactional

✔ Propagation

✔ Rollback Rules

✔ Best Practices