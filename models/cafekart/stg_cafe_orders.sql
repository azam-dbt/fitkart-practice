with src as (
    select
       *
    from {{ source('cafe_raw', 'orders_raw') }}
), 
dedup as(
    select *, row_number() over (partition by order_id order by updated_at desc) rn from src
)
select 
 trim(order_id) as order_id,
        trim(product_id) as product_id,
        trim(store) as store,
        qty,
        order_date,
        lower(trim(status)) as status,
        updated_at from dedup where rn =1