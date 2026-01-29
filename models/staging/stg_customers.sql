{{ config(materialized='view') }}

select
    customer_id,
    name,
    email,
    to_date(signup_date, 'dd-MM-yyyy') as signup_date,
    country
from {{ source('source', 'raw_customer') }}