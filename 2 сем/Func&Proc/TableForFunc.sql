USE my_cruise_db;

CREATE TABLE IF NOT EXISTS Employee (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,  
    first_name VARCHAR(50) NOT NULL,     
    patronymic VARCHAR(50),            
    position VARCHAR(100),          
    hire_date DATE
);

INSERT INTO Employee (last_name, first_name, patronymic, position, hire_date) VALUES
('Иванов', 'Иван', 'Иванович', 'Капитан', '2020-01-15'),
('Петрова', 'Мария', 'Сергеевна', 'Стюардесса', '2021-03-20'),
('Сидоров', 'Алексей', NULL, 'Штурман', '2019-11-10'),
('Кузнецова', 'Ольга', 'Дмитриевна', 'Бортпроводник', '2022-05-30'),
('Васильев', 'Дмитрий', NULL, 'Механик', '2018-07-22');