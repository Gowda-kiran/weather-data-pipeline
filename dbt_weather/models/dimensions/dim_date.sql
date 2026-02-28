WITH source AS (
    SELECT * FROM {{ ref('stg_weather') }}
),

dim_date AS (
    SELECT DISTINCT
        DATE(recorded_at) AS date
    FROM source
)

SELECT
    {{ dbt_utils.generate_surrogate_key(['date']) }} AS date_id,
    date,
    DAY(date)                                        AS day,
    MONTH(date)                                      AS month,
    YEAR(date)                                       AS year,
    QUARTER(date)                                    AS quarter,
    DAYOFWEEK(date)                                  AS day_of_week,
    CASE WHEN DAYOFWEEK(date) IN (1, 7) 
         THEN TRUE ELSE FALSE END                    AS is_weekend
FROM dim_date