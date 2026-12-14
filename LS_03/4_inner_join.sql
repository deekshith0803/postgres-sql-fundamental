
-- inner join -> returns only the matching rows from both table

SELECT
    users.name AS user_name,
    posts.title AS post_title,
    posts.status,
    posts.views
FROM posts
INNER JOIN users
--  matching row
    ON posts.user_id = users.id
WHERE posts.status = 'published'
ORDER BY posts.views DESC;