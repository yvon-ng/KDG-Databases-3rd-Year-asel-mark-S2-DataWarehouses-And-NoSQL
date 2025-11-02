SELECT u.*
FROM user_table u
LEFT JOIN treasure t ON t.owner_id = u.id
WHERE t.id IS NULL;

-- update 1 random user without treasure by inserting new treasure
INSERT INTO treasure (id, difficulty, terrain, city_city_id, owner_id)
SELECT
    decode('11111111111111111111111111111111', 'hex') AS id,        -- new treasure id
    3 AS difficulty,                  -- or any difficulty you want
    2 AS terrain,                     -- or any terrain value
    u.city_city_id,                   -- reuse user's city
    u.id AS owner_id                  -- link treasure to the user
FROM user_table u
LEFT JOIN treasure t ON t.owner_id = u.id
WHERE t.id IS NULL
LIMIT 1;

-- get user

SELECT u.*
FROM user_table u
JOIN treasure t ON t.owner_id = u.id
WHERE t.id = decode('11111111111111111111111111111111', 'hex');