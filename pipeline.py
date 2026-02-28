import subprocess
import sys
import os
from ingestion.fetch_weather import fetch_weather_data, save_weather_data
from ingestion.upload_to_stage import upload_to_stage
from ingestion.load_to_raw import load_to_raw
from transformation.raw_to_staging import transform_raw_to_staging

def run_pipeline():
    print("🚀 Starting Weather Pipeline...")
    print("=" * 50)
    
    # Step 1 - Fetch data
    print("\n📡 Step 1: Fetching weather data...")
    data = fetch_weather_data()
    if not data:
        print("❌ Pipeline stopped: No data fetched")
        return
    
    # Step 2 - Save to file
    filename = save_weather_data(data)
    
    # Step 3 - Upload to stage
    print("\n☁️ Step 2: Uploading to Snowflake stage...")
    upload_to_stage(filename)
    
    # Step 4 - Load to RAW
    print("\n📥 Step 3: Loading to RAW table...")
    load_to_raw()
    
    # Step 5 - Snowpark transformation
    print("\n⚙️ Step 4: Running Snowpark transformation...")
    transform_raw_to_staging()
    
    # Step 6 - dbt run
    print("\n🔧 Step 5: Running dbt models...")
    dbt_run = subprocess.run(
        ["dbt", "run"],
        cwd="dbt_weather",
        capture_output=True,
        text=True
    )
    print(dbt_run.stdout)
    if dbt_run.returncode != 0:
        print(f"❌ dbt run failed: {dbt_run.stderr}")
        return
    
    # Step 7 - dbt test
    print("\n🧪 Step 6: Running dbt tests...")
    dbt_test = subprocess.run(
        ["dbt", "test"],
        cwd="dbt_weather",
        capture_output=True,
        text=True
    )
    print(dbt_test.stdout)
    if dbt_test.returncode != 0:
        print(f"❌ dbt tests failed: {dbt_test.stderr}")
        return
    
    print("\n" + "=" * 50)
    print("✅ Pipeline completed successfully!")
    
    
if __name__ == "__main__":
    run_pipeline()