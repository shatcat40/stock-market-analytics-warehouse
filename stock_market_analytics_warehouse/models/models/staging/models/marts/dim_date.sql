{{ config(materialized='table') }}

with dates as (
  select distinct price_date as date
  from {{ ref('stg_prices') }}
)
select
  date,
  cast(strftime('%Y', date) as integer) as year,
  cast(strftime('%m', date) as integer) as month,
  cast(strftime('%d', date) as integer) as day,
  cast(strftime('%W', date) as integer) as week_of_year,
  cast(strftime('%w', date) as integer) as day_of_week,  -- 0=Sun ... 6=Sat
  case when strftime('%w', date) in ('0','6') then 1 else 0 end as is_weekend
from dates