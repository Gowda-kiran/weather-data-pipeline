with source as(SELECT * from {{ref('stg_weather')}}),
dim_city as(
    SELECT DISTINCT city, country FROM source
    )
select 
    {{dbt_utils.generate_surrogate_key(['city','country'])}} as city_id,
    city,
    country
from dim_city
