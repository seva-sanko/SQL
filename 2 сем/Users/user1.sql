mysql -u cruise_user1 -puser1 my_cruise_db

SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
START TRANSACTION;

SELECT vessel_name, vessel_capacity FROM Vessel WHERE vessel_id = 999;

SELECT vessel_name, vessel_capacity FROM Vessel WHERE vessel_id = 999;

SELECT vessel_name, vessel_capacity FROM Vessel WHERE vessel_id = 999;

COMMIT;