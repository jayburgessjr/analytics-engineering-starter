from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.bash import BashOperator

default_args = {
    "owner": "data-platform",
    "retries": 1,
    "retry_delay": timedelta(minutes=5),
}

with DAG(
    dag_id="elt_ecommerce",
    description="ELT pipeline: Airbyte → Warehouse → dbt build",
    start_date=datetime(2025, 1, 1),
    schedule_interval="@daily",
    catchup=False,
    default_args=default_args,
    tags=["elt","dbt","airbyte"],
):
    extract_load = BashOperator(
        task_id="airbyte_sync_ecommerce",
        bash_command="echo 'Airbyte sync ecommerce connection'"
    )

    dbt_build = BashOperator(
        task_id="dbt_build",
        bash_command="cd /opt/airflow/dags/repo/dbt && dbt deps && dbt build"
    )

    extract_load >> dbt_build
