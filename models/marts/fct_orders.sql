{{ config(
    materialized='table',
    schema='analytics'
) }}

with orders as (
    select * from {{ ref('stg_orders') }}
),

customers as (
    select * from {{ ref('stg_customers') }}
),

payments as (
    select
        order_id,
        sum(amount) as total_amount,
        max(
            case
                when payment_status = 'SUCCESS' then 1
                else 0
            end
        ) as is_paid
    from {{ ref('stg_payments') }}
    group by order_id
)

select
    o.order_id,
    o.order_date,
    o.order_status,
    c.customer_id,
    c.name as customer_name,
    c.country,
    p.total_amount,
    case
        when p.is_paid = 1 then 'PAID'
        else 'UNPAID'
    end as payment_flag
from orders o
left join customers c
    on o.customer_id = c.customer_id
left join payments p
    on o.order_id = p.order_id
