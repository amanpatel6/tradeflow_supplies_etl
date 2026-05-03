import subprocess
import logging
import pathlib

logger = logging.getLogger(__name__)


def run_dbt():
    dbt_path = pathlib.Path("transformations/tradeflow_supplies")

    logger.info("Running dbt run...")
    subprocess.run(["dbt", "run"], cwd=dbt_path, check=True)
    logger.info("dbt run complete")

    logger.info("Running dbt test...")
    subprocess.run(["dbt", "test"], cwd=dbt_path, check=False)
    logger.info("dbt test complete")