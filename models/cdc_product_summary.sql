-- Transforms the CDC-landed raw "products" table (written by InKaptur's
-- Snowflake sink from a Postgres source) into a small summary. The table and
-- columns are quoted/lower-case (the sink preserves source casing), so we
-- reference them with explicit quotes.
select
    count(*)                                          as total_products,
    sum(case when "in_stock" then 1 else 0 end)       as in_stock_count,
    sum(case when not "in_stock" then 1 else 0 end)   as out_of_stock_count,
    round(avg("price"), 2)                            as avg_price,
    max("price")                                      as max_price,
    min("price")                                      as min_price
from INKAPTUR_DEMO.JAFFLE_SHOP."products"
