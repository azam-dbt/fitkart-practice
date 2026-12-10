with src as(
select 
*
from {{source('cafe_raw','products_raw')}}
),
dedup as(
    select *, row_number() over(partition by product_id order by product_id desc) as rn from src
)
select trim (product_id) as product_id,
initcap(trim(product_name)) as product_name,
lower(trim(category)) as category,
unit_price 
from dedup where rn=1