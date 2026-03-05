{{ config(materialized='table') }}

select
  p.price_date as date,
  p.symbol,
  p.open,
  p.high,
  p.low,
  p.close,
  p.volume,
  case when p.open = 0 then null else (p.close - p.open) / p.open end as daily_return
from {{ ref('stg_prices') }} p