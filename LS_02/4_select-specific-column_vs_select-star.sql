
-- SELECT * -> returns every column
-- SELECT column_name, ... -> returns thie column that i specify

-- SELECT * FROM products;
-- SELECT name, category, price, stock FROM products;

-- AS -> createsan alias for the output of that column name
-- makes the column name easier to read
SELECT 
    name AS product_name, 
    price AS product_price, 
    category AS product_category 
FROM products