CREATE USER 'cruise_user1'@'localhost' IDENTIFIED BY 'user1';
CREATE USER 'cruise_user2'@'localhost' IDENTIFIED BY 'user2';

GRANT SELECT, UPDATE ON my_cruise_db.Vessel TO 'cruise_user1'@'localhost';
GRANT SELECT, UPDATE ON my_cruise_db.Vessel TO 'cruise_user2'@'localhost';

DELETE FROM Vessel WHERE vessel_id = 999;

INSERT INTO Vessel (vessel_id, vessel_name, vessel_capacity, vessel_cabins_count, agency_id, vessel_type_id)
VALUES (999, 'Dirty Read Test Ship', 2000, 500, 1, 1)
ON DUPLICATE KEY UPDATE vessel_capacity = 2000;