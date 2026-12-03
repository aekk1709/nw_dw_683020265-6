select
    * exclude (employee_id),
    row_number() over (order by employee_id) as employee_key,
    employee_id,
    current_timestamp as insertion_timestamp
  
from{{ ref('stg_employees') }}