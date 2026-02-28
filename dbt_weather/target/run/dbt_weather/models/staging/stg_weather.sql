
  create or replace   view WEATHER_PIPELINE.DBT_DEV.stg_weather
  
  
  
  
  as (
    with source AS(
    select * from WEATHER_PIPELINE.STAGING.weather_cleaned
)
SELECT
    city,
    country,
    temperature,
    feels_like,
    humidity,
    wind_speed,
    wind_category,
    weather_desc,
    recorded_at
FROM source
  );

