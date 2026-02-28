
  
    

create or replace transient table WEATHER_PIPELINE.MARTS.dim_weather_condition
    
    
    
    as (WITH source AS (
    SELECT * FROM WEATHER_PIPELINE.DBT_DEV.stg_weather
),

dim_weather_condition AS (
    SELECT DISTINCT
        weather_desc,
        wind_category
    FROM source
)

SELECT
    md5(cast(coalesce(cast(weather_desc as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(wind_category as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) AS condition_id,
    weather_desc,
    wind_category
FROM dim_weather_condition
    )
;


  