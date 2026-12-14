
-- count uniqe values

-- count how many uniqe posts are connected to each tag

SELECT
    t.name,
    COUNT(DISTINCT p.id) AS unique_post_count
FROM tags t
LEFT JOIN post_tags pt
    ON t.id = pt.tag_id
LEFT JOIN posts p
    ON pt.post_id = p.id
GROUP BY t.id, t.name
ORDER BY t.id DESC 