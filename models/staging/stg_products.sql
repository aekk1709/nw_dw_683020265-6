select
    cast(split_part(supplier_ids, ';', 1) as integer)   as supplier_id,
    id                                                  as product_id,
    product_code,
    product_name,
    description,
    standard_cost,
    list_price,
    reorder_level,
    target_level,
    quantity_per_unit,
    discontinued = 1 as discontinued,
    minimum_reorder_quantity,
    case when category = 'Dairy' then 'Dairy products'
         else category end                              as category,
    attachments
from {{source('raw', 'products')}}