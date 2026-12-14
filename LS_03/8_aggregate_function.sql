
-- aggregate function -> calculate one result from many row

-- COUNT(*)               -> Counts all rows, including rows with NULL values
-- COUNT(col)             -> Counts non-NULL values in a column
-- COUNT(DISTINCT col)    -> Counts unique non-NULL values in a column
-- SUM(col)               -> Adds up numeric or interval values (ignores NULLs)
-- AVG(col)               -> Calculates the average of numeric values (ignores NULLs)
-- MIN(col)               -> Finds the smallest value across rows (ignores NULLs)
-- MAX(col)               -> Finds the largest value across rows (ignores NULLs)
-- STRING_AGG(col, sep)   -> Joins non-NULL text values into one string using a separator
-- ARRAY_AGG(col)         -> Collects row values into a PostgreSQL array
-- BOOL_AND(col)          -> Returns true if every non-NULL boolean value in the group is true
-- BOOL_OR(col)           -> Returns true if at least one non-NULL boolean value in the group is true
-- JSONB_AGG(expr)        -> Collects rows or expressions into a JSONB array 

SELECT 
    COUNT(*) AS total_posts,
    COUNT(*) FILTER(WHERE status = 'published') AS published_post ,
    SUM(views) AS total_views,
    ROUND(AVG(views), 2) AS avg_views,
    MIN(views) AS lowest_views,
    MAX(views) AS highest_views
FROM posts;