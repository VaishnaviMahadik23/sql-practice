-- ==========================================================
-- File: create_database.sql
-- Topic: SQL Basics
-- Description: Creating and using a database in MySQL
-- Database: company_db
-- ==========================================================

-- View all existing databases
SHOW DATABASES;

-- Create a new database
CREATE DATABASE company_db;

-- Select the database for use
USE company_db;

-- Verify the selected database
SELECT DATABASE();

-- (Optional) Delete the database
-- Uncomment the line below only if you want to remove it.

-- DROP DATABASE company_db;