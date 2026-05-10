SELECT * FROM cruise_client_count;

-- найти 3 самых популярных круиза 
SELECT cruise_name, clients_count
FROM cruise_client_count
ORDER BY clients_count DESC
LIMIT 3;