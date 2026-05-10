USE my_cruise_db;

DROP TABLE IF EXISTS VesselTypeStats;

CREATE TABLE IF NOT EXISTS VesselTypeStats (
    vessel_type_id INT PRIMARY KEY,
    vessel_type_class VARCHAR(100) NOT NULL,
    vessels_count INT DEFAULT 0
);

INSERT INTO VesselTypeStats (vessel_type_id, vessel_type_class, vessels_count)
SELECT 
    vt.vessel_type_id,
    vt.vessel_type_class,
    COUNT(v.vessel_id) as vessels_count
FROM VesselType vt
LEFT JOIN Vessel v ON vt.vessel_type_id = v.vessel_type_id
GROUP BY vt.vessel_type_id, vt.vessel_type_class;


DROP TRIGGER IF EXISTS after_vessel_insert;

DELIMITER //

CREATE TRIGGER after_vessel_insert
AFTER INSERT ON Vessel
FOR EACH ROW
BEGIN
    UPDATE VesselTypeStats 
    SET vessels_count = vessels_count + 1
    WHERE vessel_type_id = NEW.vessel_type_id;
    
    IF ROW_COUNT() = 0 THEN
        INSERT INTO VesselTypeStats (vessel_type_id, vessel_type_class, vessels_count)
        SELECT NEW.vessel_type_id, vt.vessel_type_class, 1
        FROM VesselType vt
        WHERE vt.vessel_type_id = NEW.vessel_type_id;
    END IF;
END//

DELIMITER ;

DROP TRIGGER IF EXISTS after_vessel_delete;

DELIMITER //

CREATE TRIGGER after_vessel_delete
AFTER DELETE ON Vessel
FOR EACH ROW
BEGIN
    UPDATE VesselTypeStats 
    SET vessels_count = vessels_count - 1
    WHERE vessel_type_id = OLD.vessel_type_id;
END//

DELIMITER ;

DROP TRIGGER IF EXISTS after_vessel_update;

DELIMITER //

CREATE TRIGGER after_vessel_update
AFTER UPDATE ON Vessel
FOR EACH ROW
BEGIN
    IF OLD.vessel_type_id != NEW.vessel_type_id THEN
        UPDATE VesselTypeStats 
        SET vessels_count = vessels_count - 1
        WHERE vessel_type_id = OLD.vessel_type_id;
        
        UPDATE VesselTypeStats 
        SET vessels_count = vessels_count + 1
        WHERE vessel_type_id = NEW.vessel_type_id;
        
        IF ROW_COUNT() = 0 THEN
            INSERT INTO VesselTypeStats (vessel_type_id, vessel_type_class, vessels_count)
            SELECT NEW.vessel_type_id, vt.vessel_type_class, 1
            FROM VesselType vt
            WHERE vt.vessel_type_id = NEW.vessel_type_id;
        END IF;
    END IF;
END//

DELIMITER ;

DROP TRIGGER IF EXISTS after_vesseltype_insert;

DELIMITER //

CREATE TRIGGER after_vesseltype_insert
AFTER INSERT ON VesselType
FOR EACH ROW
BEGIN
    INSERT INTO VesselTypeStats (vessel_type_id, vessel_type_class, vessels_count)
    VALUES (NEW.vessel_type_id, NEW.vessel_type_class, 0);
END//

DELIMITER ;

DROP TRIGGER IF EXISTS before_vesseltype_delete;

DELIMITER //

CREATE TRIGGER before_vesseltype_delete
BEFORE DELETE ON VesselType
FOR EACH ROW
BEGIN
    DECLARE vessel_count INT;
    SELECT COUNT(*) INTO vessel_count FROM Vessel WHERE vessel_type_id = OLD.vessel_type_id;
    
    IF vessel_count > 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'нельзя удалить тип судна: существуют суда этого типа';
    END IF;
END//

DELIMITER ;

DROP TRIGGER IF EXISTS after_vesseltype_delete;

DELIMITER //

CREATE TRIGGER after_vesseltype_delete
AFTER DELETE ON VesselType
FOR EACH ROW
BEGIN
    DELETE FROM VesselTypeStats WHERE vessel_type_id = OLD.vessel_type_id;
END//

DELIMITER ;

DROP TRIGGER IF EXISTS after_vesseltype_update;

DELIMITER //

CREATE TRIGGER after_vesseltype_update
AFTER UPDATE ON VesselType
FOR EACH ROW
BEGIN
    IF OLD.vessel_type_class != NEW.vessel_type_class THEN
        UPDATE VesselTypeStats 
        SET vessel_type_class = NEW.vessel_type_class
        WHERE vessel_type_id = NEW.vessel_type_id;
    END IF;
END//

DELIMITER ;

UPDATE Vessel 
SET vessel_type_id = 1 
WHERE vessel_type_id = 9;

DELETE FROM Vessel WHERE vessel_type_id = 9;
DELETE FROM VesselType WHERE vessel_type_id = 9;

select * from VesselTypeStats;

