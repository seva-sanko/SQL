USE my_cruise_db;

CREATE VIEW cruise_client_count AS
SELECT
	c.cruise_id,
    c.cruise_name,
    c.cruise_date,
    COUNT(ccc.client_id) AS clients_count
FROM
	Cruise c
INNER JOIN ClientCruiseCabin ccc ON c.cruise_id = ccc.cruise_id
GROUP BY c.cruise_id;