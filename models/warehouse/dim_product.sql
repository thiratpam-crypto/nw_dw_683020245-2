-- มิติสินค้า: 1 แถว = สินค้า 1 รายการ
-- พับชื่อบริษัทผู้จำหน่ายเข้ามาในตาราง

with products as (
    select * from {{ref('stg_product')}}
),

suppliers as (
    select * from {{ref('stg_product')}}
)

select
    row_number() over (order by p.product_id) as product_key,   --surrogate key
    p.product_id,                                               --natural key จากระบบต้นทาง
    p.product_code,