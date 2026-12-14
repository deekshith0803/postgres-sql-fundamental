 
 -- foreign key -> is a column that points to the primary key of another table

-- id in users table -> primary key | parent key
-- user_id in posts table -> is foreign kef it points to the primary key of users table 
-- every post you created that must belong to a existing users

SELECT id, name
FROM users;

SELECT id, user_id, title
FROM posts