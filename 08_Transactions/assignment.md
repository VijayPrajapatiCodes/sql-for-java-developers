# 📝 SQL Transactions Assignment

---

# 🟢 Level 1 (Basics)

1. Define Transaction.
2. Explain why Transactions are required.
3. Explain Transaction Lifecycle.
4. Write syntax for START TRANSACTION.
5. Explain COMMIT.
6. Explain ROLLBACK.
7. Explain SAVEPOINT.
8. Explain ACID.
9. Write all ACID properties.
10. Difference between COMMIT and ROLLBACK.
11. Difference between SAVEPOINT and ROLLBACK.
12. Difference between Auto Commit and Manual Commit.
13. Explain transaction consistency.
14. Explain transaction isolation.
15. List five applications where transactions are used.

---

# 🟡 Level 2 (SQL Coding)

16. Create an accounts table.
17. Insert sample records.
18. Transfer ₹500 using START TRANSACTION.
19. Commit the transaction.
20. Verify balances.
21. Perform another transaction and rollback.
22. Verify original balances.
23. Create two SAVEPOINTS.
24. Rollback to the first SAVEPOINT.
25. Release a SAVEPOINT.
26. Check current isolation level.
27. Change isolation level.
28. Use FOR UPDATE.
29. Use FOR SHARE.
30. Lock and unlock a table.

---

# 🟠 Level 3 (Intermediate)

31. Demonstrate Dirty Read.
32. Demonstrate Non-Repeatable Read.
33. Demonstrate Phantom Read.
34. Compare all isolation levels.
35. Explain Repeatable Read with an example.
36. Explain Serializable with an example.
37. Compare Shared Lock and Exclusive Lock.
38. Compare Row Lock and Table Lock.
39. Compare Optimistic and Pessimistic Locking.
40. Explain Lost Update Problem.

---

# 🔵 Level 4 (Spring Boot)

41. Create a Money Transfer Service using @Transactional.
42. Use rollbackFor.
43. Use noRollbackFor.
44. Use readOnly=true.
45. Use timeout.
46. Use REQUIRED propagation.
47. Use REQUIRES_NEW propagation.
48. Demonstrate NESTED propagation.
49. Implement Optimistic Locking using @Version.
50. Implement Pessimistic Locking using @Lock.

---

# 🔴 Level 5 (Concurrency)

51. Simulate a deadlock using two sessions.
52. Resolve the deadlock.
53. Demonstrate lock waiting.
54. Demonstrate row-level locking.
55. Demonstrate table-level locking.
56. Show InnoDB deadlock report.
57. Explain deadlock prevention techniques.
58. Explain starvation.
59. Compare deadlock and starvation.
60. Explain retry strategy.

---

# 🟣 Level 6 (Real Projects)

61. Banking Transaction System.
62. ATM Withdrawal System.
63. Wallet Transfer.
64. UPI Payment.
65. Online Shopping Checkout.
66. Flight Booking.
67. Railway Reservation.
68. Hospital Billing.
69. Inventory Management.
70. Payroll Processing.

---

# 🟤 Level 7 (System Design)

71. Design transaction flow for Amazon Checkout.
72. Design transaction flow for PhonePe.
73. Design transaction flow for Google Pay.
74. Design transaction flow for IRCTC.
75. Design transaction flow for BookMyShow.
76. Explain how to avoid overselling.
77. Explain how to prevent duplicate payments.
78. Explain transaction retry mechanism.
79. Explain transaction timeout handling.
80. Explain distributed transactions.

---

# ⚫ Level 8 (FAANG Challenge)

81. Explain MVCC.
82. Explain Snapshot Isolation.
83. Explain Two Phase Commit (2PC).
84. Explain Saga Pattern.
85. Explain XA Transactions.
86. Explain eventual consistency.
87. Compare Local vs Distributed Transactions.
88. Design a high-concurrency payment system.
89. Design a scalable order management system.
90. Explain transaction handling in Microservices.

---

# 🏆 Final Challenge Project

Build a **Mini Banking System** using Java + JDBC + MySQL.

Features:
- Create Account
- Deposit
- Withdraw
- Transfer Money
- Transaction History
- Rollback on Failure
- Savepoints
- Deadlock-safe Transfer
- Optimistic Locking (JPA version)
- Pessimistic Locking
- Proper Exception Handling
- Logging
- Unit Testing