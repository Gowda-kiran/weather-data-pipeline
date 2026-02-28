
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select city
from WEATHER_PIPELINE.MARTS.dim_city
where city is null



  
  
      
    ) dbt_internal_test