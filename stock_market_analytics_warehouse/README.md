Stock Market Analytics Warehouse

A dbt-powered analytics warehouse that transforms raw stock price data into analytics-ready models for reporting and KPI exploration.

Tech: dbt Core, dbt-sqlite, SQLite, Python

Data flow

Source: prices.db (raw prices table from Artifact 1 ingestion)

Staging: stg_prices (typed columns + cleaned dates)

Marts: dim_date, dim_symbol, fact_stock_prices

Metric: daily_return = (close - open) / open

How to run

    dbt debug

    dbt run

    dbt test

    dbt docs generate

    dbt docs serve

Key models

stg_prices: standardizes raw schema

dim_date: calendar attributes for time-based rollups

dim_symbol: unique tickers

fact_stock_prices: daily price facts + daily_return

Data quality

Includes dbt tests:

not_null and unique constraints on key fields


dbt version: 1.10

Adapter: dbt-sqlite

Python: 3.12