-- Staging: one row per account. Cleaning and type-casting only.
with source as (
    select * from {{ source('clouddesk_raw', 'accounts') }}
)

select
    account_id,
    trim(company_name)                                   as company_name,
    coalesce(trim(industry), 'Unknown')                  as industry,      -- 4 NULLs in raw
    coalesce(trim(region), 'Unknown')                    as region,        -- 17 NULLs in raw
    safe_cast(nullif(signup_date, '') as date)           as signup_date,
    safe_cast(nullif(updated_at, '') as timestamp)       as updated_at
from source
