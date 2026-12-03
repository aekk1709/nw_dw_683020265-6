with known_shippers as (
    select
        row_number() over (order by shipper_id) as shipper_key,
        shipper_id,
        shipper_company
    from {{ ref('stg_shippers') }}
),

unknown_shipper as (
    select
        0 as shipper_key,
        cast(null as integer) as shipper_id,
        'Unknown' as shipper_company
)

select
    shipper_key,
    shipper_id,
    shipper_company,
    current_timestamp as insertion_timestamp
from known_shippers

union all

select
    shipper_key,
    shipper_id,
    shipper_company,
    current_timestamp as insertion_timestamp
from unknown_shipper