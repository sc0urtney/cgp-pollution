
-- Capital Greenspace Project: Air Pollution
-- 01_create_tables.sql
-- Create tables in Oracle: all tables start with CGP

-- To run this file, connect to sqlcl: @cgp/scripts/sql/01_create_tables.sql
-- To list all your Oracle tables: SELECT * FROM tab;
-- To delete tables: DROP TABLE table_name;

CREATE TABLE cgp_trees (
    FID NUMBER,
    OBJECTID NUMBER PRIMARY KEY,
    Ward VARCHAR2(255), 
    SpeciesCommon VARCHAR2(255),
    GenusName VARCHAR2(255),
    FamilyName VARCHAR2(255),
    Foliage VARCHAR2(255),
    Easting NUMBER,
    Northing NUMBER);


CREATE TABLE cgp_traffic (
    identifier VARCHAR2(255) PRIMARY KEY,
    class VARCHAR2(100),
    roadNumber VARCHAR2(100),
    name1 VARCHAR2(255),
    length NUMBER,
    startNode VARCHAR2(255),
    endNode VARCHAR2(255),
    count_id VARCHAR2(255),
    aadf_21 NUMBER,
    aadf_22 NUMBER,
    aadf_23 NUMBER,
    aadf_24 NUMBER,
    aadf_25 NUMBER,
    assignment_distance NUMBER,
    snap_distance NUMBER,
    method VARCHAR2(100),
    geometry_wkt CLOB
);

-- AIR POLLUTION TABLES (A2, A4)

CREATE TABLE cgp_sensor_sites (
    site_id VARCHAR2(100) PRIMARY KEY,
    site_name VARCHAR2(100),
    site_type VARCHAR2(100),
    easting NUMBER,
    northing NUMBER,
    pollutants_monitored VARCHAR2(255),
    aqma_status VARCHAR2(255),
    distance_to_exposure_m NUMBER,
    distance_to_kerb_m NUMBER,
    colocated_continuous_analyser VARCHAR2(255),
    tube_height_m NUMBER);

CREATE TABLE cgp_no2 (
    site_id VARCHAR2(255) PRIMARY KEY,
    easting NUMBER,
    northing NUMBER,
    site_type VARCHAR2(255),
    capture_monitoring_period_pct NUMBER,
    capture_2024_pct NUMBER,
    year_2020 NUMBER,
    year_2021 NUMBER,
    year_2022 NUMBER,
    year_2023 NUMBER,
    year_2024 NUMBER);

CREATE TABLE cgp_no2_sensors (
    site_id VARCHAR2(100) PRIMARY KEY,
    site_name VARCHAR2(100),
    site_type VARCHAR2(100),
    easting NUMBER,
    northing NUMBER,
    pollutants_monitored VARCHAR2(255),
    aqma_status VARCHAR2(255),
    distance_to_exposure_m NUMBER,
    distance_to_kerb_m NUMBER,
    colocated_continuous_analyser VARCHAR2(255),
    tube_height_m NUMBER,
    capture_monitoring_period_pct NUMBER,
    capture_2024_pct NUMBER,
    year_2020 NUMBER,
    year_2021 NUMBER,
    year_2022 NUMBER,
    year_2023 NUMBER,
    year_2024 NUMBER);