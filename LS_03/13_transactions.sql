-- Multiple SQL statements run as one safe unit
-- Real-world examples:
-- * Placing an order
-- * Reducing stock of that product
-- * Creating a payment record
-- * Transferring money
-- * Creating a user record with related profile data

BEGIN;

UPDATE posts
SET status = 'published'
WHERE title = 'POST_2_TITLE';

SAVEPOINT status_update;

UPDATE posts
SET views = 145
WHERE title = 'POST_2_TITLE';

SELECT title, status, views
FROM posts
ORDER BY title;

-- Undo only the views update, keep status = 'published'
ROLLBACK TO SAVEPOINT status_update;

COMMIT;