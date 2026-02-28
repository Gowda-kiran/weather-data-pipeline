
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select city_id
from WEATHER_PIPELINE.MARTS.fact_weather_readings
where city_id is null



  
  
      
    ) dbt_internal_test