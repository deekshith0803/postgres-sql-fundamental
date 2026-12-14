
-- sub queries -> one queri inside another queeri 
-- run inner queri first then run outer queri 

-- which post perform better than avg views
SELECT 
    title,
    status,
    views
FROM posts
WHERE views > (
    SELECT AVG(views) 
    FROM posts
)
ORDER BY views DESC; 
