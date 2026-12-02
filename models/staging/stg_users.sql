-- Staging: one row per user. Cleaning and type-casting only.
-- role casing is fixed (Admin -> admin). Email is trimmed and lowercased.
with source as (
    select * from {{ source('clouddesk_raw', 'users') }}
)

select
    user_id,
    account_id,
    lower(trim(email))                                   as email,
    lower(trim(role))                                    as role,
    safe_cast(nullif(created_at, '') as date)            as created_at,
    safe_cast(nullif(last_login, '') as date)            as last_login,    -- NULL = never logged in
    safe_cast(nullif(updated_at, '') as timestamp)       as updated_at
from source
