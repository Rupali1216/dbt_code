{{ config(
    materialized="table",
    pre_hook="TRUNCATE TABLE {{ this }}"
) }}

WITH tb1 as(
    select * from {{ref('customers')}})
select * from tb1
