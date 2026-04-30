CREATE TABLE IF NOT EXISTS DEV_DB.DEV_SCHEMA.cicd_test (
    id INT,
    name STRING
);

MERGE INTO DEV_DB.DEV_SCHEMA.cicd_test t
USING (SELECT 2 AS id, 'From_GitHub' AS name) s
ON t.id = s.id
WHEN MATCHED THEN UPDATE SET name = s.name
WHEN NOT MATCHED THEN INSERT (id, name) VALUES (s.id, s.name);
