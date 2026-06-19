# inkaptur-cdc-demo

Minimal dbt project used to demo InKaptur transformations running on
**CDC-ingested data**: a Postgres `products` table captured by Debezium and
landed in Snowflake by InKaptur's Snowflake sink, then summarized by the
`cdc_product_summary` model.
