DROP TABLE IF EXISTS basics.app_event;

CREATE TABLE basics.app_event(
    -- UUID -> create a unique id with 128bit automaticaly
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    event_name TEXT NOT NULL,

    --JSONB -> a binary formate of json that can be indexed for fast data retrival
    metadata JSONB DEFAULT '{}'::jsonb,

    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO basics.app_event (event_name, metadata) 
VALUES
    (
        'sign-up', 
        '{"browser": "chrome"}'
    ),
    (
        'sign-up', 
        '{"user": "deekshith"}'
    );

SELECT * FROM basics.app_event;

SELECT 
    event_name,
    metadata ->> 'browser' AS browser
FROM basics.app_event
WHERE metadata ? 'browser';