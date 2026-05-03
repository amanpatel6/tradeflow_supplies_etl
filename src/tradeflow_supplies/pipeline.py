import logging
from datetime import datetime
from src.tradeflow_supplies.extract import load_api_key, fetch_ecommerce_data, save_to_landing_zone
from src.tradeflow_supplies.load import read_from_landing_zone, create_dlt_pipeline, load_to_duckdb, verify_duckdb_load
from src.tradeflow_supplies.transform import run_dbt

logger = logging.getLogger(__name__)

pipeline_runtime = datetime.now().strftime("%Y%m%d_%H%M%S")
pipeline_runtime = "20260502_120000"

data = read_from_landing_zone(pipeline_runtime)
pipeline = create_dlt_pipeline()
load_to_duckdb(pipeline, data)
verify_duckdb_load(pipeline)
run_dbt()