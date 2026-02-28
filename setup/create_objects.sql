CREATE DATABASE IF NOT EXISTS weather_pipeline;
USE weather_pipeline;

-- RAW → store data exactly as it comes from API, no changes at all, pure JSON (VARIANT)
-- STAGING → cleaned, flattened, typed data (Snowpark does this)
-- MARTS → final Star Schema lives here (dbt writes dim and fact tables here) — this is what analysts/dashboards query
-- DBT_DEV → your personal sandbox where dbt runs models during development before promoting to MARTS — think of it like a dev branch in Git

CREATE SCHEMA IF NOT EXISTS RAW;
CREATE SCHEMA IF NOT EXISTS STAGING;
CREATE SCHEMA IF NOT EXISTS MARTS;
CREATE SCHEMA IF NOT EXISTS DBT_DEV;


--Snowflake charges per second of warehouse uptime, so keeping it alive when idle burns credits for nothing.
--BEST PRACTICES :
-- Dev warehouses    → AUTO_SUSPEND = 60   (save cost)
-- Prod warehouses   → AUTO_SUSPEND = 300  (avoid cold starts)
-- Reporting         → AUTO_SUSPEND = 120  (balance)

-- AUTO_RESUME = TRUE means your pipeline never fails just because the warehouse was suspended
-- it wakes up automatically when a query hits it. Without this you'd have to manually start it every time.
CREATE WAREHOUSE IF NOT EXISTS weather_wh
  WAREHOUSE_SIZE = 'X-SMALL'
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE;

-- Why not just INSERT directly from Python?
-- You could, but:

-- Slow for large data (row by row)
-- COPY INTO is bulk optimized and much faster
-- Stage gives you a place to inspect files before loading
-- Industry standard pattern
CREATE stage IF NOT EXISTS RAW.WEATHER_STAGE
  FILE_FORMAT = (TYPE = 'JSON');

CREATE TABLE IF NOT EXISTS RAW.WEATHER_RAW (
  RAW_JSON VARIANT,
  LOADED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS STAGING.WEATHER_CLEANED (
    city            STRING,
    country         STRING,
    temperature     FLOAT,
    feels_like      FLOAT,
    humidity        INT,
    wind_speed      FLOAT,
    wind_category   STRING,
    weather_desc    STRING,
    recorded_at     TIMESTAMP
);

USE WAREHOUSE WEATHER_WH;