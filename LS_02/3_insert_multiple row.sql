INSERT INTO products (name, category, price, stock, sku, description)
VALUES
    ( 'Mechanical Numpad Wireless', 'Peripherals', 2199.00, 18, 'PRD-NP-010', 'Compact 21-key wireless number pad with USB-C'),
    ( 'Cat 8 Braided Ethernet Cable 3m', 'Networking', 699.00, 50, 'PRD-ET-011', 'High-speed shielded network cable for low-latency connections'),
    ( 'Monitor Light Bar LED', 'Displays', 3299.00, 0, 'PRD-LB-012', 'Asymmetric screen light bar with wireless dial controller');

SELECT name, category, price, stock, sku
FROM products
WHERE sku in ('PRD-NP-010', 'PRD-LB-012');