select
    id           as shipper_id,
    company      as supplier_company
  
from{{source('raw', 'shippers')}}