-- SELECT name, category, price, is_active
-- FROM products
-- WHERE category = 'Peripherals';

-- UPDATE products
-- SET price = ROUND(price * 1.10, 2)
-- WHERE category = 'Peripherals';

-- SELECT name, category, price, is_active
-- FROM products
-- WHERE category = 'Peripherals';

SELECT name, stock, is_active
FROM products
WHERE stock = 0;

UPDATE products 
SET is_active = FALSE
WHERE stock = 0;

SELECT name, stock, is_active
FROM products
WHERE stock = 0;