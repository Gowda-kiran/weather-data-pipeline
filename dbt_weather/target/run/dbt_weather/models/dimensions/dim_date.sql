
  
    

create or replace transient table WEATHER_PIPELINE.MARTS.dim_date
    
    
    
    as (WITH source AS (
    SELECT * FROM WEATHER_PIPELINE.DBT_DEV.stg_weather
),

dim_date AS (
    SELECT DISTINCT
        DATE(recorded_at) AS date
    FROM source
)

SELECT
    md5(cast(coalesce(cast(date as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) AS date_id,
    date,
    DAY(date)                                        AS day,
    MONTH(date)                                      AS month,
    YEAR(date)                                       AS year,
    QUARTER(date)                                    AS quarter,
    DAYOFWEEK(date)                                  AS day_of_week,
    CASE WHEN DAYOFWEEK(date) IN (1, 7) 
         THEN TRUE ELSE FALSE END                    AS is_weekend
FROM dim_date
    )
;


  