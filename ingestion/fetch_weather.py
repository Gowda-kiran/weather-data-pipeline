import requests
import json
import os
from datetime import datetime
from config import api_key, CITIES

os.makedirs("data", exist_ok=True)


def fetch_weather_data():
    weather_data = []
    for city in CITIES:
        url = f"http://api.openweathermap.org/data/2.5/weather?q={city}&appid={api_key}&units=metric"
        response = requests.get(url)
        if response.status_code == 200:
            weather_data.append(response.json())
            print(f"✅ Fetched data for {city}")
        else:
            print(f"❌ Failed for {city} - Status: {response.status_code}")
    return weather_data


def save_weather_data(data):
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"data/weather_{timestamp}.json"
    with open(filename, "w") as f:
        json.dump(data, f, indent=4)

    print(f"✅ Weather data saved to {filename}")
    return filename


if __name__ == "__main__":
    data = fetch_weather_data()
    if data:
        save_weather_data(data)
        print("✅ Weather data fetching and saving completed successfully.")
    else:
        print("No data fetched. Exiting.")
