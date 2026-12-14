
-- NOT NULL, UNIQUE, CHECK, DEFAULT ...

DROP TABLE IF EXISTS basics.accounts;

CREATE TABLE basics.accounts(
    id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    age INTEGER CHECK (age > 18),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO basics.accounts (full_name, email, age)
VALUES ('deekshith', 'deekshith@gmail.com', 21);

INSERT INTO basics.accounts (full_name, email, age)
VALUES ('ardra', 'ardra@gmail.com', 20);

-- name not null
-- INSERT INTO basics.accounts (email, age)
-- VALUES ('no_name@gmail.com', 21);

-- age linit
-- INSERT INTO basics.accounts (full_name, email, age)
-- VALUES ('sreeyutha', 'sreeyutha@gmail.com', 17);

-- unique email
-- INSERT INTO basics.accounts (full_name, email, age)
-- VALUES ('deekshith', 'deekshith@gmail.com', 21);

SELECT * FROM basics.accounts;