WITH source AS (
    SELECT * FROM {{ ref('stg_weather') }}
),

dim_weather_condition AS (
    SELECT DISTINCT
        weather_desc,
        wind_category
    FROM source
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['weather_desc', 'wind_category']) }} AS condition_id,
    weather_desc,
    wind_category
FROM dim_weather_condition