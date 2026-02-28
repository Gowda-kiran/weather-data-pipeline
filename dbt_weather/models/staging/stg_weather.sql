with source AS(
    select * from {{ source('staging','weather_cleaned')}}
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