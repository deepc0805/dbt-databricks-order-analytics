{{ config(
    materialized = 'view'
) }}

select
    order_id,
    customer_id,
    to_date(order_date, 'dd-MM-yyyy') as order_date,
    upper(order_status) as order_status
from {{ source('source', 'raw_orders') }}
