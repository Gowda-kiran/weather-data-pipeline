
  
    

create or replace transient table WEATHER_PIPELINE.MARTS.fact_weather_readings
    
    
    
    as (WITH stg AS (
    SELECT * FROM WEATHER_PIPELINE.DBT_DEV.stg_weather
),

city AS (
    SELECT * FROM WEATHER_PIPELINE.MARTS.dim_city
),

date AS (
    SELECT * FROM WEATHER_PIPELINE.MARTS.dim_date
),

condition AS (
    SELECT * FROM WEATHER_PIPELINE.MARTS.dim_weather_condition
)

SELECT
    md5(cast(coalesce(cast(stg.city as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(stg.recorded_at as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) AS reading_id,
    city.city_id,
    date.date_id,
    condition.condition_id,
    stg.temperature,
    stg.feels_like,
    stg.humidity,
    stg.wind_speed,
    stg.recorded_at
FROM stg
LEFT JOIN city
    ON stg.city = city.city
LEFT JOIN date
    ON DATE(stg.recorded_at) = date.date
LEFT JOIN condition
    ON stg.weather_desc = condition.weather_desc
    AND stg.wind_category = condition.wind_category
    )
;


  