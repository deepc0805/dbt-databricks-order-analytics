{{ config(materialized='view') }}

select
    payment_id,
    order_id,
    amount,
    payment_method,
    payment_status
from {{ source('source', 'raw_payments') }}