-- create database
CREATE DATABASE first_db;


-- ==========================================
-- MOST USEFUL PSQL META-COMMANDS (INSIDE PSQL)
-- ==========================================

-- \l             -> Lists all databases on the server
-- \c db_name     -> Connects to db_name (e.g., \c first_db postgres)
-- \dn            -> Lists all schemas in the current database
-- \dt            -> Lists tables in the current search_path
-- \dt *.*        -> Lists all tables across every schema | \dt basics.* — Lists only tables inside the basics schema.
-- \d table_name  -> Shows columns, data types, defaults, indexes, and constraints
-- \dx            -> Lists installed extensions in the current database
-- \i file.sql    -> Runs a SQL file from inside psql
-- \x             -> Toggles expanded (vertical) display mode for wide rows
-- \timing        -> Toggles query execution time display
-- \q             -> Quits psql and returns to zsh