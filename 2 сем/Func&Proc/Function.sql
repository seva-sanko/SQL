USE my_cruise_db;

DROP FUNCTION IF EXISTS format_name;


DELIMITER //

CREATE FUNCTION format_name(
	last_name VARCHAR(50), 
    first_name VARCHAR(50),    
    patronymic VARCHAR(50)      
) 
RETURNS VARCHAR(100)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE formatted_name VARCHAR(100);
    
    IF patronymic IS NOT NULL AND patronymic != '' THEN
        SET formatted_name = CONCAT(last_name, ' ', LEFT(first_name, 1), '.', LEFT(patronymic, 1), '.');
    ELSE
        SET formatted_name = CONCAT(last_name, ' ', LEFT(first_name, 1), '.');
    END IF;
    
    RETURN formatted_name;
END //

DELIMITER ;

SELECT 
    employee_id,
    last_name AS Фамилия,
    first_name AS Имя, 
    patronymic AS Отчество,
    format_name(last_name, first_name, patronymic) AS Форматированное_ФИО
FROM Employee;