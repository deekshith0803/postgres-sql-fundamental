 
 --RETURNING -> it return back the rows immediately after INSERT, UPDATE & DELETE ...

INSERT INTO products (name, category, price, stock, is_active, sku, description)
VALUES
    ( 'Noise-Cancelling Over-Ear Headphones', 'Audio', 8999.00, 14, true, 'PRD-HP-013', 'Wireless ANC headphones with 40-hour battery life and USB-C charging')
RETURNING id, name, category, stock, created_at;

UPDATE products
SET stock = stock + 1
WHERE sku = 'PRD-HP-013'
RETURNING name, stock, category;

DELETE FROM products
WHERE sku = 'PRD-HP-013'
RETURNING id, name, category;