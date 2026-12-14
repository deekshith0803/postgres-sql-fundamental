
-- one parent row have many child rows
-- one user can create many posts
-- but one post always belongs to one user

-- users -> parent table
-- posts -> child table

-- posts.user_id == users.id

-- show all posts with their auther
SELECT 
    users.name,
    posts.title,
    posts.status
FROM posts
INNER JOIN users
    ON users.id = posts.user_id
ORDER BY users.name, posts.title; 