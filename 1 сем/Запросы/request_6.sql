SELECT
    c.client_id,
    c.client_full_name
FROM
    Client c
WHERE
    NOT EXISTS (
        SELECT 1
        FROM ClientCruiseCabin b
        JOIN Cruise cr ON b.cruise_id = cr.cruise_id
        JOIN Vessel v ON cr.vessel_id = v.vessel_id
        WHERE v.vessel_name = '"Дух"'
          AND b.client_id = c.client_id 
    );
    