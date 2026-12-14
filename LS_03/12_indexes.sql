 
--  index -> help postgres find the row faster 

SELECT id, title, status, views, user_id
FROM posts;

-- /posts?status=published 

SELECT id, title, status
FROM posts
WHERE status = 'published';

-- idx_posts_status
-- idx -> index / id 
-- posts -> table name
-- status -> column name

CREATE INDEX IF NOT EXISTS idx_posts_status
ON posts(status);

SELECT title, status, views
FROM posts 
WHERE status = 'published'
ORDER BY views DESC; 

-- composit index
CREATE INDEX IF NOT EXISTS idx_posts_status_views
ON posts(status, views DESC);

-- /users/:id/posts

select id, title , views
FROM posts
WHERE user_id = (
    SELECT id 
    FROM users
    WHERE name = 'Ardra '
);

CREATE INDEX IF NOT EXISTS idx_posts_user_id
ON posts(user_id);