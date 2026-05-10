mysql -u cruise_viewer -pview my_cruise_db

SELECT * FROM cruise_client_count LIMIT 5;

INSERT INTO Vessel VALUES (2001, 'Test', 1000, 200, 1, 1, 1);

UPDATE Cruise SET cruise_name = 'Test' WHERE cruise_id = 1;

SELECT * FROM Vessel;




SELECT cruise_id, cruise_name, clients_count 
FROM cruise_client_count 
WHERE cruise_id = 3001;

SELECT cruise_id, cruise_name, clients_count 
FROM cruise_client_count 

WHERE cruise_id = 3001;

SELECT cruise_id, cruise_name, clients_count 
FROM cruise_client_count 
WHERE cruise_id = 3001;

SELECT cruise_id, cruise_name, clients_count 
FROM cruise_client_count 
WHERE cruise_id = 3001;