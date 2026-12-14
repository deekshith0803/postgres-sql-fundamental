 -- like -> case sensitive pattern match
 -- ilike -> case in sensitive pattern match
 -- % -> any number of caracters
 -- _ -> exactly one character 

-- the % after Wireless -> anything can came after it
--  SELECT name, price 
--  FROM products
--  WHERE name LIKE 'Wireless%';

-- ilike -> Desk, desk, DESK
-- %pro_name% it matches any product name has 'pro_name' anywhere in it 
-- SELECT name, category, price
-- FROM products
-- WHERE name ILIKE '%desk%';


SELECT name, price, description
FROM products
WHERE name ILIKE '%chair%'
    OR description ILIKE '%chair%';