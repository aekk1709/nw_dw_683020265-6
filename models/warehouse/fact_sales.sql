with orders as (
    select * from {{ ref('stg_orders') }}
    union all
    select * from {{ ref('stg_legacy_orders') }}
),

order_details as (
    select * from {{ ref('stg_order_details') }}
    union all
    select * from {{ ref('stg_legacy_order_details') }}
)

select
    d.source_system,
    d.order_id,
    dt.date_key as order_date_key,
    customer.customer_key,
    employee.employee_key,
    product.product_key,
    coalesce(shipper.shipper_key, 0) as shipper_key,
    d.quantity,
    d.unit_price,
    d.discount,
    d.quantity * d.unit_price * (1 - d.discount) as net_amount,
    d.status_id,
    d.date_allocated,
    d.purchase_order_id,
    d.inventory_id,
    o.shipped_date,
    o.paid_date,
    current_timestamp as insertion_timestamp
from order_details as d
inner join orders as o
    on o.source_system = d.source_system
    and o.order_id = d.order_id
inner join {{ ref('dim_date') }} as dt
    on dt.full_date = o.order_date
inner join {{ ref('dim_customer') }} as customer
    on customer.customer_id = o.customer_id
inner join {{ ref('dim_employee') }} as employee
    on employee.employee_id = o.employee_id
inner join {{ ref('dim_product') }} as product
    on product.product_id = d.product_id
left join {{ ref('dim_shipper') }} as shipper
    on shipper.shipper_id = o.shipper_id
