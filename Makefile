.PHONY: deps seed build test docs airflow

deps:
	pip install -r requirements.txt || true
	dbt deps --project-dir dbt

seed:
	dbt seed --project-dir dbt

build:
	dbt build --project-dir dbt

test:
	dbt test --project-dir dbt

docs:
	dbt docs generate --project-dir dbt

airflow:
	# Example: local airflow start (customize for your env)
	@echo "Start Airflow and enable elt_ecommerce DAG"
