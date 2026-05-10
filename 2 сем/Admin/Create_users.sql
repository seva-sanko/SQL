CREATE USER 'cruise_viewer'@'localhost' IDENTIFIED BY 'view';

CREATE USER 'cruise_admin'@'localhost' IDENTIFIED BY 'admin';

GRANT SELECT ON my_cruise_db.cruise_client_count TO 'cruise_viewer'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE ON my_cruise_db.Vessel TO 'cruise_admin'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON my_cruise_db.Cruise TO 'cruise_admin'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON my_cruise_db.ClientCruiseCabin TO 'cruise_admin'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON my_cruise_db.Client TO 'cruise_admin'@'localhost';
GRANT SELECT ON my_cruise_db.cruise_client_count TO 'cruise_admin'@'localhost';

FLUSH PRIVILEGES;