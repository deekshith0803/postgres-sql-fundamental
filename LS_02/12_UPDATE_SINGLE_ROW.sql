SELECT name, price, stock, sku
FROM products
WHERE sku = 'PRD-KB-001';

UPDATE products
SET price = 3999.00,
    stock = 21
WHERE sku = 'PRD-KB-001';

SELECT name, price, stock, sku
FROM products
WHERE sku = 'PRD-KB-001';