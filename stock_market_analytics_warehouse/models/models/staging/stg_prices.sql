{{ config(materialized='table') }}

select
    symbol,
    date(date) as price_date,
    cast(open as real) as open,
    cast(high as real) as high,
    cast(low as real) as low,
    cast(close as real) as close,
    cast(volume as integer) as volume
from {{ source('raw', 'prices') }}
where symbol is not null
  and date is not null