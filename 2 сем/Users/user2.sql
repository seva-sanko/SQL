 mysql -u cruise_user2 -puser456 my_cruise_db

SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
START TRANSACTION;

UPDATE Vessel SET vessel_capacity = 3500 WHERE vessel_id = 999;




ROLLBACK;

COMMIT;