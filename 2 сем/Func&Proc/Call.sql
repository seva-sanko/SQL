DELETE FROM TourOperator WHERE tour_operator_id > 120;
DELETE FROM TravelAgency WHERE agency_id > 30;

-- Тест 1: Оба новые
CALL LinkOperatorToAgency('TestOp1', 'TestAgency1');

-- Тест 2: Турфирма существует, оператор новый  
CALL LinkOperatorToAgency('TestOp2', 'TestAgency1');

-- Тест 3: Туроператор существует, фирма новая
CALL LinkOperatorToAgency('TestOp1', 'TestAgency2');

-- Тест 4: Оба существуют
CALL LinkOperatorToAgency('TestOp2', 'TestAgency2');