# Mastering dbt Core with Google Cloud Platform

This repository provides a comprehensive guide to using **dbt Core** with **BigQuery** as your data warehouse on Google Cloud Platform. It is designed for data engineers, analysts, and anyone interested in modern data transformation workflows.

## What is dbt Core?

**dbt (data build tool)** is an open-source command-line tool that enables data teams to transform data in their warehouse by writing modular SQL queries. dbt handles dependency management, testing, documentation, and deployment of data models.

### Key Features of dbt Core

- **Modular SQL Development:** Organize your transformations as reusable models.
- **Version Control:** Integrate with Git for collaborative development.
- **Testing:** Write tests to ensure data quality.
- **Documentation:** Auto-generate documentation for your models.
- **Deployment:** Run transformations locally or in CI/CD pipelines.

## Why BigQuery?

**BigQuery** is Google Cloud's fully managed, serverless data warehouse. It is designed for fast SQL analytics on large datasets.

### Benefits of Using BigQuery with dbt

- **Scalability:** Handle petabyte-scale data with ease.
- **Performance:** Fast query execution using distributed architecture.
- **Integration:** Seamless connection with dbt for transformation workflows.
- **Cost Efficiency:** Pay only for the queries you run.

## Typical Workflow

1. **Connect dbt to BigQuery:** Configure your `profiles.yml` to authenticate and connect to your BigQuery project.
2. **Develop Models:** Write SQL files in the `models/` directory to define transformations.
3. **Run dbt:** Use `dbt run` to execute transformations in BigQuery.
4. **Test Models:** Add tests in the `tests/` directory and run `dbt test`.
5. **Document Models:** Use `dbt docs generate` and `dbt docs serve` for documentation.
6. **Deploy:** Integrate with CI/CD for automated deployments.

## Example dbt Project Structure

my_dbt_project/
├── models/
│   ├── staging/
│   └── marts/
├── tests/
├── dbt_project.yml
└── README.md

