select
    row_number() over (order by shippers_id) as shipper_key,
    shippers_id,
    shippers_company,
    current_timestamp as insertion_timestamp
from {{ ref('stg_shippers') }}

union all

select
    0 as shipper_key,
    cast(null as bigint) as shipper_id,
    'Unknown' as shipper_company,
    current_timestamp as insertion_timestamp