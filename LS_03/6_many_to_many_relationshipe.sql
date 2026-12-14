
-- one post can have multiple tags
-- one tag can associated with multiple posts

-- posts.id === post_tags.post_id 
-- tags.id === post_tags.tag_id

-- show every post with its tags
 SELECT 
    posts.title AS post_title,
    tags.name AS tag_name
FROM post_tags
INNER JOIN posts
    ON post_tags.post_id = posts.id
INNER JOIN tags
    ON post_tags.tag_id = tags.id
ORDER BY posts.title, tags.name;