
/*
==========================================================
Create Database Schemas
==========================================================

Purpose:
    This script is used to create three schemas
    inside the DataWarehouse database.

    The three schemas are:
        1. Bronze
        2. Silver
        3. Gold

==========================================================
*/

-- Select the DataWarehouse database
USE DataWarehouse;

-- Create Bronze schema
CREATE SCHEMA Bronze;

-- Check all available schemas
SELECT name
FROM sys.schemas;

-- Create Silver schema
CREATE SCHEMA Silver;

-- Create Gold schema
CREATE SCHEMA Gold;

-- Display the created schemas
SELECT name
FROM sys.schemas;
