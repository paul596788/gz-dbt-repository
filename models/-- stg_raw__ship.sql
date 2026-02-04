 -- stg_raw__ship.sql

 with

 source as (

     select * from {{ source('raw', 'sales') }}

 ),

 renamed as (

     select
         date_date,
         orders_id,
         pdt_id as products_id 
         revenue,
         quantity

     from source

 )

 select * from renamed-- code generation failed! source('raw', 'sales')-- code generation failed! source('raw', 'ship')