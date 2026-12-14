
-- IN -> value must match one item from the list
-- NOT IN -> value must not match any item from the list
-- BETWEEN -> value must inside a list

-- SELECT name, category
-- FROM products
-- WHERE category IN ('Accessories', 'Furniture');

-- SELECT name, category
-- FROM products
-- WHERE category NOT IN ('Accessories', 'Furniture');

-- SELECT name, price
-- FROM products
-- WHERE price BETWEEN 1000 AND 5000;

SELECT name, price, category,stock
FROM products
WHERE category IN ('Accessories', 'Furniture')
    AND price BETWEEN 1000 AND 15000;