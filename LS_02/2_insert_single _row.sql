INSERT INTO products (name, category, price, stock, sku, description)
VALUES
    ( 'Laptop Stand Aluminum', 'Accessories', 1599.00, 32, 'PRD-LS-009', 'Foldable riser with heat-dissipating cutouts');

SELECT * FROM products WHERE sku = 'PRD-LS-009';