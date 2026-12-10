# Hello App

A hello-world [Databricks App](https://docs.databricks.com/aws/en/dev-tools/databricks-apps/) (Streamlit) on top of a Lakeflow Declarative Pipeline, deployed with Declarative Automation Bundles.

`samples.nyctaxi.trips` → `trips_clean` → `daily_trips` → app

## Deploy and Run

Replace `<profile>` with your Databricks CLI profile.

```shell
databricks bundle deploy -p <profile>
databricks bundle run hello_app_pipeline -p <profile>
databricks bundle run hello_app -p <profile>
```

`bundle summary` shows the app URL.

## Clean Up

```shell
databricks bundle destroy -p <profile>
```
