USE my_cruise_db;


CREATE TABLE IF NOT EXISTS VesselTypeStats (
    vessel_type_id INT PRIMARY KEY,
    vessel_type_class VARCHAR(100) NOT NULL,
    vessels_count INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (vessel_type_id) REFERENCES VesselType(vessel_type_id)
);


INSERT INTO VesselTypeStats (vessel_type_id, vessel_type_class, vessels_count)
SELECT 
    vt.vessel_type_id,
    vt.vessel_type_class,
    COUNT(v.vessel_id) as vessels_count
FROM VesselType vt
LEFT JOIN Vessel v ON vt.vessel_type_id = v.vessel_type_id
GROUP BY vt.vessel_type_id, vt.vessel_type_class;



INSERT INTO VesselTypeStats (vessel_type_id, vessel_type_class, vessels_count)
SELECT 
    vt.vessel_type_id,
    vt.vessel_type_class,
    COUNT(v.vessel_id) as vessels_count
FROM VesselType vt
LEFT JOIN Vessel v ON vt.vessel_type_id = v.vessel_type_id
GROUP BY vt.vessel_type_id, vt.vessel_type_class;


DELIMITER //

CREATE TRIGGER after_vessel_insert
AFTER INSERT ON Vessel
FOR EACH ROW
BEGIN
    UPDATE VesselTypeStats 
    SET vessels_count = vessels_count + 1,
        last_updated = CURRENT_TIMESTAMP
    WHERE vessel_type_id = NEW.vessel_type_id;
    
    IF ROW_COUNT() = 0 THEN
        INSERT INTO VesselTypeStats (vessel_type_id, vessel_type_class, vessels_count)
        SELECT NEW.vessel_type_id, vt.vessel_type_class, 1
        FROM VesselType vt
        WHERE vt.vessel_type_id = NEW.vessel_type_id;
    END IF;
END//

DELIMITER ;


DELIMITER //

CREATE TRIGGER after_vessel_delete
AFTER DELETE ON Vessel
FOR EACH ROW
BEGIN
    UPDATE VesselTypeStats 
    SET vessels_count = vessels_count - 1,
        last_updated = CURRENT_TIMESTAMP
    WHERE vessel_type_id = OLD.vessel_type_id;
    
END//

DELIMITER ;


DELIMITER //

CREATE TRIGGER after_vessel_update
AFTER UPDATE ON Vessel
FOR EACH ROW
BEGIN
    IF OLD.vessel_type_id != NEW.vessel_type_id THEN
        UPDATE VesselTypeStats 
        SET vessels_count = vessels_count - 1,
            last_updated = CURRENT_TIMESTAMP
        WHERE vessel_type_id = OLD.vessel_type_id;
        
        UPDATE VesselTypeStats 
        SET vessels_count = vessels_count + 1,
            last_updated = CURRENT_TIMESTAMP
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


DELIMITER //

-- Триггер при обновлении названия типа судна
CREATE TRIGGER after_vesseltype_update
AFTER UPDATE ON VesselType
FOR EACH ROW
BEGIN
    IF OLD.vessel_type_class != NEW.vessel_type_class THEN
        UPDATE VesselTypeStats 
        SET vessel_type_class = NEW.vessel_type_class,
            last_updated = CURRENT_TIMESTAMP
        WHERE vessel_type_id = NEW.vessel_type_id;
    END IF;
END//

DELIMITER ;