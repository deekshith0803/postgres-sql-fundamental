CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE products(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK(price >= 0),
    stock INTEGER DEFAULT 0 CHECK(stock >= 0),
    is_active BOOLEAN DEFAULT true,
    sku TEXT UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO products (name, category, price, stock, is_active, sku, description)
VALUES
    ( 'Wireless Mechanical Keyboard', 'Peripherals', 4599.00, 24, true, 'PRD-KB-001', 'Compact 75% hot-swappable keyboard with tactile switches'),
    ( 'USB-C Multiport Hub', 'Accessories', 1899.50, 45, true, 'PRD-HB-002', '7-in-1 hub with HDMI 4K, PD charging, and SD card reader'),
    ( 'Ergonomic Mesh Office Chair', 'Furniture', 12499.00, 8, true, 'PRD-CH-003', NULL),
    ( '27-Inch IPS Monitor', 'Displays', 16999.00, 12, true, 'PRD-MN-004', 'Full HD IPS panel with wide viewing angles for coding and design'),
    ( 'Studio Condenser Microphone', 'Audio', 5290.00, 0, false, 'PRD-MC-005', 'Cardioid USB microphone currently out of stock'),
    ( 'Desk Mat XL Charcoal', 'Accessories', 799.00, 60, true, 'PRD-DM-006', 'Water-resistant stitched-edge desk mat'),
    ( 'Portable NVMe SSD 1TB', 'Storage', 7499.00, 15, true, 'PRD-SD-007', 'High-speed external solid-state drive'),
    ( 'Webcam 1080p Autofocus', 'Peripherals', 2450.00, 0, false, 'PRD-WC-008', NULL);


SELECT * FROM products;