-- Project: Supermarket Database Management System
-- Author: Ahamed Hamza
-- Module: DDL
-- Purpose: Create and verify the supermarket database

-- Step 1: Create database
CREATE DATABASE IF NOT EXISTS supermarket_db;

-- Step 2: Display available databases
SHOW DATABASES;

-- Step 3: Select database
USE supermarket_db;

-- Step 4: Verify selected database
SELECT DATABASE();
