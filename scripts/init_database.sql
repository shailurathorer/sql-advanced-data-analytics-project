/*
=============================================================
Create Database and Schema
=============================================================
Script Purpose:
    Creates a new database named 'DataWarehouseAnalytics' and a
    'gold' schema inside it. Drops the database first if it exists.

WARNING:
    Running this script drops 'DataWarehouseAnalytics' and the 'gold'
    schema, deleting all data in them. In MySQL a schema is a separate
    database, so if you also have the data warehouse project on this
    same MySQL server, its gold views will be deleted too. If that
    happens, run that project's ddl_gold.sql again to rebuild them.
=============================================================
*/

DROP DATABASE IF EXISTS DataWarehouseAnalytics;
CREATE DATABASE DataWarehouseAnalytics;

USE DataWarehouseAnalytics;

DROP SCHEMA IF EXISTS gold;
CREATE SCHEMA gold;
