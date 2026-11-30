select
    * exclude (id),
    id           as employee_id
  
from{{source('raw', 'employees')}}