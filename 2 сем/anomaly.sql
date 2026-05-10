USE my_cruise_db;


GRANT SELECT, INSERT, UPDATE ON my_cruise_db.VesselType TO 'user1'@'localhost';
GRANT SELECT, INSERT, UPDATE ON my_cruise_db.VesselType TO 'user2'@'localhost';
GRANT SELECT ON my_cruise_db.Vessel TO 'user1'@'localhost';
GRANT SELECT ON my_cruise_db.Vessel TO 'user2'@'localhost';



DELETE FROM Vessel WHERE vessel_id IN (1001, 1002, 1003);
DELETE FROM VesselType WHERE vessel_type_id IN (100, 101);

INSERT INTO VesselType (vessel_type_id, vessel_type_class) 
VALUES 
(100, 'Тестовый тип A'),
(101, 'Тестовый тип B');

INSERT INTO Vessel (vessel_id, vessel_name, vessel_capacity, vessel_cabins_count, agency_id, vessel_type_id)
VALUES 
(1001, 'Test Ship 1', 2000, 500, 1, 100),
(1002, 'Test Ship 2', 1500, 300, 1, 100),
(1003, 'Test Ship 3', 1800, 400, 1, 101);


-- Грязное чтение (Dirty Read) - READ UNCOMMITTED
-- (User1)
SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
START TRANSACTION;
SELECT vessel_name, vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- Test Ship 1, 2000

-- (User2)  
SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
START TRANSACTION;
UPDATE Vessel SET vessel_capacity = 3000 WHERE vessel_id = 1001;

-- видит незакоммиченные данные
SELECT vessel_name, vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- Test Ship 1, 3000 

ROLLBACK;

SELECT vessel_name, vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- Test Ship 1, 2000

COMMIT;




-- Неповторяющееся чтение (Non-repeatable Read) - READ COMMITTED
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT vessel_name, vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- Test Ship 1, 2000

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
UPDATE Vessel SET vessel_capacity = 2500 WHERE vessel_id = 1001;
COMMIT;

SELECT vessel_name, vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- Test Ship 1, 2500 

COMMIT;



-- Фантомное чтение (Phantom Read) - REPEATABLE READ
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
START TRANSACTION;
SELECT COUNT(*) as ship_count FROM Vessel WHERE vessel_type_id = 100;
-- 2
 
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
START TRANSACTION;
INSERT INTO Vessel (vessel_id, vessel_name, vessel_capacity, vessel_cabins_count, agency_id, vessel_type_id)
VALUES (1004, 'Phantom Ship', 2200, 450, 1, 100);
COMMIT;

SELECT COUNT(*) as ship_count FROM Vessel WHERE vessel_type_id = 100;
-- 3

COMMIT;




-- Потерянное обновление (Lost Update) - READ COMMITTED
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- 2000

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- 2000

UPDATE Vessel SET vessel_capacity = vessel_capacity - 500 WHERE vessel_id = 1001;
SELECT vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- 1500
COMMIT;

UPDATE Vessel SET vessel_capacity = vessel_capacity + 300 WHERE vessel_id = 1001;
SELECT vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- 1800
COMMIT;

SELECT vessel_capacity FROM Vessel WHERE vessel_id = 1001;
-- 1800 (должно быть 1700: 2000 - 500 + 300)




-- Демонстрация SERIALIZABLE (нет аномалий)
SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
START TRANSACTION;
SELECT COUNT(*) as ship_count FROM Vessel WHERE vessel_type_id = 101;
-- 1

SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
START TRANSACTION;
INSERT INTO Vessel (vessel_id, vessel_name, vessel_capacity, vessel_cabins_count, agency_id, vessel_type_id)
VALUES (1005, 'New Serial Ship', 2400, 500, 1, 101);
-- будет ждать, пока cессия 1 не завершит транзакцию

SELECT COUNT(*) as ship_count FROM Vessel WHERE vessel_type_id = 101;
-- 1 (фантомов нет)
COMMIT;

-- теперь сессия 2 может выполнить INSERT
COMMIT;



