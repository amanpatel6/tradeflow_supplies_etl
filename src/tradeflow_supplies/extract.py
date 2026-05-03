from dotenv import load_dotenv
import os
import pathlib
import requests 
import logging 
import json

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def load_api_key():
    logger.info("Loading API key from environment")
    load_dotenv()
    
    api_key = os.getenv("API_KEY")
    
    if api_key is None:
        raise ValueError("API_KEY not found in .env file")
    
    logger.info("API key loaded successfully")
    return api_key

def fetch_ecommerce_data(api_key: str) -> dict:
    logger.info("Starting data fetch for all endpoints")

    base_url = "https://playground.tasman.ai/api/v1"

    endpoints = ["categories", "suppliers", "products", "customers", "orders", "order-items"]

    headers = {
        "accept": "application/json",
        "Authorization": f"Token {api_key}"
    }
    
    all_data = {}
    
    for endpoint in endpoints:
        logger.info(f"Fetching data from endpoint: {endpoint}")
        results = []
        url = f"{base_url}/{endpoint}/"

        while url:
            response = requests.get(url, headers=headers)
            response.raise_for_status()
            data = response.json()
            results.extend(data["results"])
            url = data["next"]

        logger.info(f"Fetched {len(results)} records from {endpoint}")
        all_data[endpoint] = results

    logger.info("Completed data fetch for all endpoints")
    return all_data

def save_to_landing_zone(data: dict, pipeline_runtime: str) -> None:
    logger.info("Saving data to landing zone")
    landing_zone = pathlib.Path("landing_zone") / pipeline_runtime
    landing_zone.mkdir(parents=True, exist_ok=True)

    for endpoint, records in data.items():
        filepath = landing_zone / f"{endpoint}.json"
        with open(filepath, "w") as f:
            json.dump(records, f, indent=2)
        logger.info(f"Saved {len(records)} records to {filepath}")

    logger.info("Landing zone save complete")