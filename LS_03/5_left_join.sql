
-- left join -> keep all the rows from the left table 
-- if right table has matching data, postgreSQL include that
-- if it don't have any matching data it return null

-- posts table -> left table
-- comments table -> right table

--  because every posts have comments
-- some post will have 100 comments some will have 0

SELECT 
    posts.title AS post_title,
    comments.body AS comment_body
FROM posts
LEFT JOIN comments
    ON posts.id = comments.post_id
ORDER BY posts.title;