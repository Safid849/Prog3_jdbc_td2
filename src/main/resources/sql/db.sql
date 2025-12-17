psql -U postgres
CREATE USER mini_dish_db_manager
WITH PASSWORD 'password';
CREATE DATABASE mini_dish_db
OWNER mini_dish_db_manager;
GRANT CONNECT ON DATABASE mini_dish_db TO mini_dish_db_manager;
\c mini_dish_db
GRANT USAGE, CREATE ON SCHEMA public TO mini_dish_db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE
      ON ALL TABLES IN SCHEMA public
          TO mini_dish_db_manager;
