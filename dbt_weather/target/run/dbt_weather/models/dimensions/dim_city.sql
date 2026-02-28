
  
    

create or replace transient table WEATHER_PIPELINE.MARTS.dim_city
    
    
    
    as (with source as(SELECT * from WEATHER_PIPELINE.DBT_DEV.stg_weather),
dim_city as(
    SELECT DISTINCT city, country FROM source
    )
select 
    md5(cast(coalesce(cast(city as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(country as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) as city_id,
    city,
    country
from dim_city
    )
;


  