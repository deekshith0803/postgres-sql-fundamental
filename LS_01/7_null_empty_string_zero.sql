
-- null -> unknown / missing value 
-- empty string -> string value but it contains no characters
-- zero -> actual numeric value of zero

DROP TABLE IF EXISTS basics.value_example;

CREATE TABLE basics.value_example(
    id SERIAL PRIMARY KEY,
    nick_name TEXT,
    bio TEXT,
    score INTEGER
);

INSERT INTO basics.value_example (nick_name, bio, score)
VALUES
    (null, 'learning postgreSQL', 10),
    ('', 'empty nick name', 20),
    ('deekshith', '', 0),
    ('ardra', null, 0);
 
SELECT * FROM basics.value_example;

SELECT * FROM basics.value_example
-- WHERE nick_name IS null;
-- WHERE nick_name = '';
-- WHERE nick_name = '';
-- WHERE score = 0;
WHERE nick_name IS NOT null;