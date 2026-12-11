
IF DB_ID('PerformanceGarageDB') IS NULL
    CREATE DATABASE PerformanceGarageDB;
GO
SELECT name FROM sys.databases WHERE name = 'PerformanceGarageDB';

USE PerformanceGarageDB;
SELECT DB_NAME() AS CurrentDatabase;
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE';