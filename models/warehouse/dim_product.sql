with products as (
    select * from {{ ref('stg_products')}}   
),

suppliers as (
    select * from {{ ref('stg_suppliers') }}
)

from products p
left join suppliers s on s.supplier_id = p.supplier_id