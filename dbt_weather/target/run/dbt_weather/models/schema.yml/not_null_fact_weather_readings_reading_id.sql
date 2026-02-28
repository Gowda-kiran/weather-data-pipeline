
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select reading_id
from WEATHER_PIPELINE.MARTS.fact_weather_readings
where reading_id is null



  
  
      
    ) dbt_internal_test