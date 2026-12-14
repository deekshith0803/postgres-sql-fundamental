-- INSERT INTO products (name, category, price, stock, is_active, sku, description)
-- VALUES
--     ( 'Temp Test Item', 'Testing', 99.00, 5, true, 'PRD-TMP-999', 'Temporary item for insert testing');

SELECT name, category, price, sku
FROM products
WHERE sku = 'PRD-TMP-999';

DELETE FROM products 
WHERE sku = 'PRD-TMP-999';

SELECT name, category, price, sku
FROM products
WHERE sku = 'PRD-TMP-999';