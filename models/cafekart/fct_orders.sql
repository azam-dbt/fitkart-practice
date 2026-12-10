{{ config(materialized='incremental', unique_key='order_id') }}
select   o.order_id,
    o.product_id,
    p.product_name,
    p.category,
    o.store,
    o.qty,
    o.qty * p.unit_price as amount,
    o.order_date,
    o.status,
    o.updated_at
from {{ ref('stg_cafe_orders') }} o
left join {{ ref('stg_cafe_products') }} p
    on o.product_id = p.product_id
{% if is_incremental() %}
where o.updated_at > (select max(updated_at) from {{ this }})
{% endif %}