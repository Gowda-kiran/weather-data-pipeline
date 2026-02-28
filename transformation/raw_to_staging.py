import sys
import os
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from snowflake.snowpark import Session
from snowflake.snowpark.functions import col, when, to_timestamp
from config import SNOWFLAKE_CONFIG

def get_session():
    return Session.builder.configs({
        "account": SNOWFLAKE_CONFIG["account"],
        "user": SNOWFLAKE_CONFIG["user"],
        "password": SNOWFLAKE_CONFIG["password"],
        "database": SNOWFLAKE_CONFIG["database"],
        "schema": SNOWFLAKE_CONFIG["schema"],
        "warehouse": SNOWFLAKE_CONFIG["warehouse"],
        "role": SNOWFLAKE_CONFIG["role"]
    }).create()
    
def transform_raw_to_staging():
    session = get_session()
    
    try:
        raw_df = session.table("weather_pipeline.raw.weather_raw")
        
        cleaned = raw_df.select(
            col("raw_json")["name"].cast("string").alias("city"),
            col("raw_json")["sys"]["country"].cast("string").alias("country"),
            col("raw_json")["main"]["temp"].cast("float").alias("temperature"),
            col("raw_json")["main"]["feels_like"].cast("float").alias("feels_like"),
            col("raw_json")["main"]["humidity"].cast("int").alias("humidity"),
            col("raw_json")["wind"]["speed"].cast("float").alias("wind_speed"),
            col("raw_json")["weather"][0]["description"].cast("string").alias("weather_desc"),
            col("loaded_at").alias("recorded_at")
        )
        
        cleaned = cleaned.withColumn("wind_category",
            when(col("wind_speed") < 3, "Calm")
            .when(col("wind_speed") < 8, "Breeze")
            .otherwise("Windy")
        )
        
        
        cleaned.select(
            "city", "country", "temperature", "feels_like",
            "humidity", "wind_speed", "wind_category", 
            "weather_desc", "recorded_at"
        ).write.mode("append").save_as_table("WEATHER_pipeline.STAGING.WEATHER_CLEANED")
        print("✅ Data transformed and loaded into staging successfully.")
        
    except Exception as e:
        print(f"❌ Error in transformation: {e}")
        
    finally:
        session.close()
        
if __name__ == "__main__":
    print("🔄 Starting transformation...")
    transform_raw_to_staging()
    print("✅ Done!")