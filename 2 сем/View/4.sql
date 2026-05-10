INSERT INTO cruise_client_count (cruise_id, cruise_name, clients_count)
VALUES (999, 'Test Cruise', 10);

UPDATE cruise_client_count SET clients_count = 100 WHERE cruise_id = 1;