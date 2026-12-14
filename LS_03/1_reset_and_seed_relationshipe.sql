
CREATE EXTENSION IF NOT EXISTS pgcrypto;
 
DROP TABLE IF EXISTS post_tags;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS users;

 CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(), 
    name TEXT NOT NULL
 );

 CREATE TABLE posts(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(), 
    user_id UUID NOT NULL REFERENCES users(id),
    title TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'draft' CHECK(status IN ('draft', 'published')),
    views INTEGER NOT NULL DEFAULT 0 CHECK (views >= 0)
 ); 

 CREATE TABLE comments(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(), 
    post_id UUID NOT NULL REFERENCES posts(id),
    body TEXT NOT NULL
 );

 CREATE TABLE tags(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL UNIQUE
 );
  
 CREATE TABLE post_tags (
    post_id UUID NOT NULL REFERENCES posts(id),
    tag_id UUID NOT NULL REFERENCES tags(ID),
    PRIMARY KEY (post_id, tag_id)
 );

 INSERT INTO users (name) VALUES
    ('Deekshith'),
    ('Ardra');

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'POST_1_TITLE', 'published', 90
FROM users
WHERE name = 'Ardra';

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'POST_2_TITLE', 'draft', 120
FROM users
WHERE name = 'Ardra';

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'POST_3_TITLE', 'published', 150
FROM users
WHERE name = 'Deekshith';

INSERT INTO comments (post_id, body)
SELECT id, 'comment for the 1 post'
FROM posts
WHERE title = 'POST_1_TITLE';

INSERT INTO comments (post_id, body)
SELECT id, 'second comment for the 1 post'
FROM posts
WHERE title = 'POST_1_TITLE';

INSERT INTO comments (post_id, body)
SELECT id, 'comment for the 3 post'
FROM posts
WHERE title = 'POST_3_TITLE'; 

INSERT INTO tags (name) VALUES 
    ('sql'),
    ('backend');

INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id
FROM posts p, tags t
WHERE p.title = 'POST_1_TITLE'
    AND t.name IN ('sql','backend');

INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id
FROM postS p, tags t
WHERE p.title = 'POST_3_TITLE'
    AND t.name = 'backend';