
-- group by -> create a group of row
-- where -> filter normal row beforing grouping
-- having -> filters groups after grouping

--  find user who create at least 2 posts

SELECT 
    u.name,
    COUNT(p.id) AS total_posts,
    SUM(p.views) AS total_views
FROM users AS u
LEFT JOIN posts AS p
    on u.id = p.user_id
GROUP BY u.id, u.name
HAVING COUNT(P.id) >= 2
ORDER BY total_views DESC;