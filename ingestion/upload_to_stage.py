import snowflake.connector
import os
from config import SNOWFLAKE_CONFIG

def get_connection():
    return snowflake.connector.connect(
        user=SNOWFLAKE_CONFIG["user"],
        password=SNOWFLAKE_CONFIG["password"],
        account=SNOWFLAKE_CONFIG["account"],
        warehouse=SNOWFLAKE_CONFIG["warehouse"],
        database=SNOWFLAKE_CONFIG["database"],
        schema=SNOWFLAKE_CONFIG["schema"],
        role=SNOWFLAKE_CONFIG["role"]
    )
    
def upload_to_stage(file_name):
    conn = get_connection()
    cursor = conn.cursor()
    try:
       
        put_command = f"PUT file://{os.path.abspath(file_name)} @weather_pipeline.raw.weather_stage AUTO_COMPRESS=TRUE"
        cursor.execute(put_command)
        print(f"✅ Uploaded {file_name} to Snowflake stage successfully.")
    except Exception as e:
        print(f"❌ Error uploading to stage: {e}")
    finally:
        cursor.close()
        conn.close()
        
if __name__ == "__main__":
    import glob
    files = glob.glob("data/weather_*.json")
    
    if files:
        latest = max(files)
        upload_to_stage(latest)
    else:
        print("❌ No weather files found")