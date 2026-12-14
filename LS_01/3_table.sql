-- FOR DELETING THE TABLE
DROP TABLE IF EXISTS basics.students;

CREATE TABLE basics.students(

    -- create a auto incrementing integer
    -- 1, -> 2, 3, ...
    -- primary key simply means this column uniquely identifies each row
    id SERIAL PRIMARY KEY,

    -- text -> string datatype
    -- not null -> these column required
    name TEXT NOT NULL,

    -- unique -> no 2 student is going to have 2 same email
    email TEXT NOT NULL UNIQUE,

    age INTEGER CHECK (age >= 16),

    -- timestamp -> store date and time
    created_at TIMESTAMP DEFAULT NOW()
);

SELECT * FROM basics.students;