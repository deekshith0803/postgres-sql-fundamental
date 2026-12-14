
-- AND -> every condition must be true
-- OR -> at least one condition must be true
-- NOT -> reverse / exclude condition


-- product where it is Accessories amd price >1000
-- SELECT name, category, price
-- FROM products
-- WHERE category = 'Accessories' AND price >=1000;

-- product where it is Accessories or Peripherals
-- SELECT name, category, price
-- FROM products
-- WHERE category = 'Accessories' OR category = 'Peripherals';

-- product where it is not Accessories
-- SELECT name, category, price 
-- FROM products
-- WHERE NOT category = 'Accessories';

-- SELECT name, category, price, stock 
-- FROM products
-- WHERE (category = 'Accessories' OR category = 'Peripherals')
--     AND stock > 0;

SELECT name, price, stock, is_active
FROM products
WHERE is_active = true
    AND (price < 1000 OR stock >= 100);