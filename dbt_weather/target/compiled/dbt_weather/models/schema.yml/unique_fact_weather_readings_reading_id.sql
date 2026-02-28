
    
    

select
    reading_id as unique_field,
    count(*) as n_records

from WEATHER_PIPELINE.MARTS.fact_weather_readings
where reading_id is not null
group by reading_id
having count(*) > 1


