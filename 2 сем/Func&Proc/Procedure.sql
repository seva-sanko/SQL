USE my_cruise_db;

DROP PROCEDURE IF EXISTS LinkOperatorToAgency;

DELIMITER //

CREATE PROCEDURE LinkOperatorToAgency(
    IN operator_name VARCHAR(100),
    IN agency_name VARCHAR(100)
)
BEGIN
    DECLARE v_operator_id INT DEFAULT NULL;
    DECLARE v_agency_id INT DEFAULT NULL;
    DECLARE v_agency_exists BOOLEAN DEFAULT FALSE;
    DECLARE v_operator_exists BOOLEAN DEFAULT FALSE;
    DECLARE message VARCHAR(200);
    
    -- Явно сбрасываем переменные
    SET v_agency_id = NULL;
    SET v_operator_id = NULL;
    SET v_agency_exists = FALSE;
    SET v_operator_exists = FALSE;
    
    SET SQL_SAFE_UPDATES = 0;
    
    -- Ищем турфирму по имени (берем первую найденную)
    SELECT agency_id INTO v_agency_id 
    FROM TravelAgency 
    WHERE agency_name = agency_name 
    LIMIT 1;  -- Добавляем LIMIT 1 чтобы гарантировать одну строку
    
    -- Проверяем найдена ли турфирма
    IF v_agency_id IS NOT NULL THEN
        SET v_agency_exists = TRUE;
    ELSE
        -- Создаем новую турфирму
        INSERT INTO TravelAgency (agency_name) VALUES (agency_name);
        SET v_agency_id = LAST_INSERT_ID();
        SET v_agency_exists = FALSE;
    END IF;
    
    -- Ищем туроператора по имени (берем первую найденную)
    SELECT tour_operator_id INTO v_operator_id 
    FROM TourOperator 
    WHERE tour_operator_name = operator_name 
    LIMIT 1;  -- Добавляем LIMIT 1 чтобы гарантировать одну строку
    
    -- Проверяем найден ли туроператор
    IF v_operator_id IS NOT NULL THEN
        SET v_operator_exists = TRUE;
        -- Обновляем связь с турфирмой
        UPDATE TourOperator SET agency_id = v_agency_id WHERE tour_operator_id = v_operator_id;
    ELSE
        -- Создаем нового туроператора
        INSERT INTO TourOperator (tour_operator_name, agency_id) VALUES (operator_name, v_agency_id);
        SET v_operator_id = LAST_INSERT_ID();
        SET v_operator_exists = FALSE;
    END IF;
    
    SET SQL_SAFE_UPDATES = 1;
    
    -- Формируем сообщение
    IF NOT v_agency_exists AND NOT v_operator_exists THEN
        SET message = 'НОВАЯ ТУРФИРМА И НОВЫЙ ТУРОПЕРАТОР: созданы и связаны';
    ELSEIF NOT v_agency_exists AND v_operator_exists THEN
        SET message = 'НОВАЯ ТУРФИРМА: создана и связана с существующим туроператором';
    ELSEIF v_agency_exists AND NOT v_operator_exists THEN
        SET message = 'НОВЫЙ ТУРОПЕРАТОР: создан и связан с существующей турфирмой';
    ELSE
        SET message = 'ОБА СУЩЕСТВУЮТ: связь между туроператором и турфирмой обновлена';
    END IF;
    
    SELECT v_operator_id as tour_operator_id, v_agency_id as travel_agency_id, message as result_message;
END //

DELIMITER ;