SELECT
    cc.cruise_name,
    cc.clients_count,
    v.vessel_name,
    ct.cruise_type_name,
    ROUND((cc.clients_count * 100.0 / v.vessel_capacity), 2) AS occupancy_percent
FROM
    cruise_client_count cc 
INNER JOIN Cruise c ON cc.cruise_id = c.cruise_id
INNER JOIN Vessel v ON c.vessel_id = v.vessel_id
INNER JOIN CruiseType ct ON c.cruise_type_id = ct.cruise_type_id
WHERE v.vessel_capacity > 0 
ORDER BY cc.clients_count DESC
LIMIT 3;