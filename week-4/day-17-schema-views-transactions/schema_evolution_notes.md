# Day 17 - Schema Evolution Notes

## 15. What is the difference between changing data and changing schema?

Changing data means modifying the information stored inside existing columns.

Examples:
- Updating a student's phone number.
- Changing a submission score.
- Updating attendance status.

Changing schema means changing the structure of the database.

Examples:
- Adding a new column.
- Creating a new table.
- Changing relationships between tables.

In Day 17, ALTER TABLE was used to change the schema, while UPDATE was used to change the data.


---

## 16. Why do real databases need ALTER TABLE?

Real databases change over time because business requirements change.

For example:
- Students may need new information like phone numbers or GitHub usernames.
- Submissions may need review dates.

ALTER TABLE allows developers and data engineers to add new fields without deleting the existing database and losing data.


---

## 17. What is a view and why is it useful?

A view is a saved SQL query that works like a virtual table.

A view does not store new data. It stores the logic needed to retrieve data from existing tables.

Views are useful because:
- They avoid writing the same query many times.
- They make reports easier to reuse.
- They simplify complex joins for users.


Example:

A student progress report can be saved as a view and used whenever managers need the report.


---

## 18. What is the difference between a table and a view?

A table stores actual data inside the database.

A view stores a SQL query that retrieves data from tables.

Difference:

| Table | View |
|---|---|
| Stores data | Stores query logic |
| Uses storage space | Usually does not store new data |
| Can directly insert/update data | Mainly used for reading reports |
| Contains raw information | Contains prepared information |


---

## 19. What does ROLLBACK do?

ROLLBACK cancels changes made during a transaction.

It returns the database to the state before the transaction started.

Example:

If I update a student's score by mistake, I can use ROLLBACK to undo that change.


---

## 20. What does COMMIT do?

COMMIT permanently saves changes made during a transaction.

After COMMIT, the changes cannot be undone with ROLLBACK.

Example:

After verifying that a review status update is correct, COMMIT saves the change permanently.


---

## 21. Why are transactions useful before dangerous updates/deletes?

Transactions are useful because they allow testing changes safely before saving them.

They protect data from mistakes.

Example:

Before deleting students or updating many records, a developer can:
1. Start a transaction.
2. Check the result.
3. Use ROLLBACK if something is wrong.
4. Use COMMIT if everything is correct.


---

## 22. What is an index in simple words?

An index is a database structure that helps find data faster.

It works like an index in a book.

Without an index, the database may check every row.

With an index, the database can find matching rows faster.


---

## 23. Which columns did you index and why?

I created indexes on:

### submissions.student_id

Used because reports often search submissions by student.


### submissions.assignment_id

Used because reports often need to find submissions for specific assignments.


### attendance.session_id

Used because attendance is frequently searched by session.


### attendance.student_id

Used because attendance history is often needed for individual students.


### enrollments.program_id

Used because managers may need to find all students inside a program.


These indexes improve query performance when tables become larger.


---

## 24. How does this prepare you for Databricks tables and views?

Day 17 concepts are similar to working with Databricks and Delta Lake.

Schema evolution is important because data structures change over time.

Views are used to create reusable reporting logic.

Transactions help maintain reliable data changes.

Indexes are related to performance optimization when working with large datasets.

Understanding these SQL concepts helps prepare for managing production data systems in Databricks.