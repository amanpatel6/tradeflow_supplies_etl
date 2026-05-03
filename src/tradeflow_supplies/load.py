import pathlib
import json
import logging
import dlt
import duckdb

logger = logging.getLogger(__name__)

def read_from_landing_zone(pipeline_runtime: str) -> dict:
    logger.info("Reading data from landing zone")
    landing_zone = pathlib.Path(f"landing_zone/{pipeline_runtime}")
    
    data = {}
    for file in landing_zone.glob("*.json"):
        logger.info(f"Reading {file.name}...")
        with open(file) as f:
            data[file.stem] = json.load(f)
        logger.info(f"Successfully loaded {len(data[file.stem])} records from {file.name}")
    
    logger.info("Landing zone read complete")
    return data


def create_dlt_pipeline():
    logger.info("Creating dlt pipeline")
    pipeline = dlt.pipeline(
        pipeline_name="tradeflow_supplies",
        destination="duckdb",
        dataset_name="bronze"
    )
    logger.info("dlt pipeline created successfully")
    return pipeline


def load_to_duckdb(pipeline, data: dict) -> None:
    logger.info("Loading data to DuckDB")
    
    for table_name, records in data.items():
        logger.info(f"Loading {table_name}...")
        pipeline.run(records, table_name=table_name, write_disposition="replace")
        logger.info(f"Successfully loaded {len(records)} records into {table_name}")
    
    logger.info("DuckDB load complete")


def verify_duckdb_load(pipeline) -> None:
    logger.info("Verifying data in DuckDB...")
    conn = duckdb.connect(f"{pipeline.pipeline_name}.duckdb")
    
    tables = conn.execute("SHOW ALL TABLES").fetchdf()
    for _, row in tables.iterrows():
        table_name = row["name"]
        schema = row["schema"]
        count = conn.execute(f"SELECT COUNT(*) FROM {schema}.{table_name}").fetchone()[0]
        logger.info(f"{schema}.{table_name}: {count} records")
    
    conn.close()
    logger.info("Verification complete")