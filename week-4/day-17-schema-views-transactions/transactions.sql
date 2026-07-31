-- =====================================
-- Task 1
-- Update score and rollback
-- Change will be cancelled
-- =====================================


START TRANSACTION;


UPDATE submissions
SET score = 100
WHERE submission_id = 1;


SELECT *
FROM submissions
WHERE submission_id = 1;


ROLLBACK;


SELECT *
FROM submissions
WHERE submission_id = 1;



-- =====================================
-- Task 2
-- Update review status and commit
-- Change will stay
-- =====================================


START TRANSACTION;


UPDATE submissions

SET 
review_status = 'reviewed',
reviewed_at = '2026-07-28'

WHERE submission_id = 2;


SELECT *
FROM submissions
WHERE submission_id = 2;


COMMIT;


SELECT *
FROM submissions
WHERE submission_id = 2;



-- =====================================
-- Task 3
-- Try deleting student
-- Foreign key should block it
-- =====================================


START TRANSACTION;


DELETE FROM students
WHERE student_id = 1;


ROLLBACK;



-- =====================================
-- Task 4
-- Soft delete enrollment
-- =====================================


START TRANSACTION;


UPDATE enrollments

SET status = 'dropped'

WHERE enrollment_id = 1;


SELECT *
FROM enrollments
WHERE enrollment_id = 1;


COMMIT;



-- =====================================
-- Task 5
-- Update score and feedback together
-- =====================================


START TRANSACTION;


UPDATE submissions

SET 
score = 95,
feedback = 'Updated after review'

WHERE submission_id = 3;



SELECT *
FROM submissions
WHERE submission_id = 3;


COMMIT;



-- =====================================
-- Explanation
-- =====================================


-- ROLLBACK:
-- Used when a mistake happens and we want
-- to return the database to the previous state.


-- COMMIT:
-- Used when changes are correct and we want
-- to permanently save them.