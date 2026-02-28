WITH stg AS (
    SELECT * FROM {{ ref('stg_weather') }}
),

city AS (
    SELECT * FROM {{ ref('dim_city') }}
),

date AS (
    SELECT * FROM {{ ref('dim_date') }}
),

condition AS (
    SELECT * FROM {{ ref('dim_weather_condition') }}
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['stg.city', 'stg.recorded_at']) }} AS reading_id,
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