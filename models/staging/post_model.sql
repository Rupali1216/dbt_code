{{ config(
    materialized="table" , 
     pre_hook="delete from {{ this }} where id is null",
     post_hook="TRUNCATE TABLE {{ref('customers')}}" 
) }} 
WITH tb1 as(
    select * from {{ref('customers')}} )
select * from tb1 
