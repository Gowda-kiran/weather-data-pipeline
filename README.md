# Weather Data Pipeline

An end-to-end data engineering project built with Python, Snowflake, Snowpark, and dbt.

## Architecture
```
OpenWeatherMap API → Python → Snowflake Stage → RAW → Snowpark → STAGING → dbt → MARTS
```

## Tech Stack

- **Python** - Data ingestion and Snowpark transformations
- **Snowflake** - Cloud data warehouse
- **Snowpark** - Python transformations inside Snowflake
- **dbt Core** - Data modeling and testing
- **Star Schema** - Dimensional data modeling
- **Snowsight** - Dashboard and visualization

## Project Structure
```
weather-pipeline/
├── ingestion/
│   ├── fetch_weather.py        # Fetch from OpenWeatherMap API
│   ├── upload_to_stage.py      # Upload to Snowflake internal stage
│   └── load_to_raw.py          # COPY INTO raw table
├── transformation/
│   └── raw_to_staging.py       # Snowpark transformations
├── setup/
│   ├── create_objects.sql      # Database, schemas, tables, stage
│   └── create_roles.sql        # RBAC setup
├── dbt_weather/
│   └── models/
│       ├── staging/            # stg_weather view
│       ├── dimensions/         # dim_city, dim_date, dim_weather_condition
│       └── facts/              # fact_weather_readings
└── pipeline.py                 # End-to-end orchestration
```

## Data Model
```
dim_city ─────────┐
dim_date ─────────┤──── fact_weather_readings
dim_weather_condition ─┘
```

## How to Run

1. Install dependencies:
```bash
pip install -r requirements.txt
```

2. Configure credentials in `config.py`

3. Run setup SQL in Snowflake:
```bash
# Run setup/create_objects.sql
# Run setup/create_roles.sql
```

4. Run full pipeline:
```bash
python pipeline.py
```

## Dashboard
Built in Snowsight with 3 charts:
- Temperature comparison by city
- Humidity comparison by city
- Wind category distribution

## Snowflake Concepts Covered
- Internal stages and COPY INTO
- VARIANT data type for semi-structured data
- Snowpark Python DataFrames
- Role-based access control (RBAC)
- Virtual warehouse auto-suspend/resume
- ELT pattern
- Star Schema dimensional modeling
- dbt models, tests, and documentation