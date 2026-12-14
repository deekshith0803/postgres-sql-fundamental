
-- aliases -> make your qureies shoter and easier to read

-- posts.title 
-- i can write like p.title

-- users.name instead we can write u.name

SELECT 
    p.title AS post_title,
    p.status,
    p.views,
    u.name  AS auther_name,
    c.body AS comment_body
FROM users AS u
INNER JOIN posts AS p 
    ON p.user_id = u.id
LEFT JOIN comments AS c
    ON c.post_id = p.id
ORDER BY p.views DESC; 