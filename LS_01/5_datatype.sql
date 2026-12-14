DROP TABLE IF EXISTS basics.product_basics;

CREATE TABLE basics.product_basics(
    id SERIAL PRIMARY KEY,

    -- string max length of 100 cheractor
    name VARCHAR(100) NOT NULL,

    description TEXT,

    stoks INTEGER DEFAULT 0,

    -- store larger whole number than integer 
    total_view BIGINT DEFAULT 0,

    -- exact decemal values 
    -- 10 -> total digits,
    -- 2 -> digits after decimal points, 9999999999.99
    price NUMERIC(10,2),

    is_active BOOLEAN DEFAULT true
);

INSERT INTO basics.product_basics
    (name, description, stoks, total_view, price, is_active)
VALUES 
    (
        'product_1',
        'product description',
        100,
        1200,
        499.99,
        true
    ),
    (
        'product_2',
        'product description',
        100,
        1200,
        499.99,
        false
    );

SELECT * FROM basics.product_basics;

select id, name, price, is_active
FROM basics.product_basics
WHERE is_active;