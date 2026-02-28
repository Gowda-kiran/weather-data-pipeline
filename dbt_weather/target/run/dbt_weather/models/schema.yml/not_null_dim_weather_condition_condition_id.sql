
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select condition_id
from WEATHER_PIPELINE.MARTS.dim_weather_condition
where condition_id is null



  
  
      
    ) dbt_internal_test