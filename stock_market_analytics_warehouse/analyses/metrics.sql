-- Top 10 average daily return by symbol
select
  symbol,
  avg(daily_return) as avg_daily_return
from {{ ref('fact_stock_prices') }}
group by symbol
order by avg_daily_return desc
limit 10;

-- Highest intraday ranges (high - low)
select
  date,
  symbol,
  (high - low) as intraday_range
from {{ ref('fact_stock_prices') }}
where high is not null and low is not null
order by intraday_range desc
limit 20;

-- Monthly performance (avg daily return) by symbol
select
  f.symbol,
  d.year,
  d.month,
  avg(f.daily_return) as avg_daily_return
from {{ ref('fact_stock_prices') }} f
join {{ ref('dim_date') }} d
  on d.date = f.date
group by f.symbol, d.year, d.month
order by f.symbol, d.year, d.month;