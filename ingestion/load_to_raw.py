import sys
import os
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

import snowflake.connector
from config import SNOWFLAKE_CONFIG

def get_connection():
    return snowflake.connector.connect(
        account=SNOWFLAKE_CONFIG["account"],
        user=SNOWFLAKE_CONFIG["user"],
        password=SNOWFLAKE_CONFIG["password"],
        database=SNOWFLAKE_CONFIG["database"],
        schema=SNOWFLAKE_CONFIG["schema"],
        warehouse=SNOWFLAKE_CONFIG["warehouse"],
        role=SNOWFLAKE_CONFIG["role"]
    )

# NOTES :
# STRIP_OUTER_ARRAY — Exactly! Without it:
# One VARIANT row = entire array of 5 cities    ❌
# [{chennai}, {bangalore}, {mumbai}...]

# With STRIP_OUTER_ARRAY = TRUE:
# Row 1 = {chennai}    ✅
# Row 2 = {bangalore}  ✅
# Row 3 = {mumbai}     ✅

# 5 separate rows instead of 1 giant row — much easier to process in Snowpark later!

# ON_ERROR = CONTINUE — Exactly! Other options for SnowPro:
# CONTINUE        → skip bad rows, load good ones
# ABORT_STATEMENT → stop everything on first error (default)
# SKIP_FILE       → skip entire file if any error found

#COPY INTO returns — Close! It copies data AND returns a status report for each file
def load_to_raw():
    conn = get_connection()
    cursor = conn.cursor()
    
    try:
        copy_command = """
        COPY INTO weather_pipeline.raw.weather_raw (raw_json)
        FROM @weather_pipeline.raw.weather_stage
        FILE_FORMAT = (TYPE = 'JSON', strip_outer_array = TRUE)
        ON_ERROR = 'CONTINUE'
        """
        cursor.execute(copy_command)
        print("✅ Data loaded into raw table successfully.")
        results = cursor.fetchall()
        for row in results:
            print(f"Loaded: {row[0]} rows")
            
    except Exception as e:
        print(f"❌ Error loading to raw: {e}")
        
    finally:
        cursor.close()
        conn.close()
        
if __name__ == "__main__":
    print("📥 Loading data from stage to RAW table...")
    load_to_raw()
    print("✅ Done!")