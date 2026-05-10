mysql -u cruise_admin -padmin my_cruise_db

SELECT * FROM cruise_client_count LIMIT 5;
SELECT * FROM Vessel LIMIT 5;
INSERT INTO Vessel (vessel_id, vessel_name, vessel_capacity, vessel_cabins_count, cabin_id, agency_id, vessel_type_id) 
VALUES (2001, 'Admin Test Ship', 1000, 200, 1, 1, 1);
UPDATE Vessel SET vessel_capacity = 1500 WHERE vessel_id = 2001;
DELETE FROM Vessel WHERE vessel_id = 2001;




INSERT INTO ClientCruiseCabin (cruise_id, client_id, cabin_id) 
VALUES (3001, 3, 4);
COMMIT;

UPDATE Vessel SET vessel_name = 'UPDATED Ship' WHERE vessel_id = 2001;
COMMIT;

DELETE FROM ClientCruiseCabin WHERE cruise_id = 3001 AND client_id = 1;
COMMIT;