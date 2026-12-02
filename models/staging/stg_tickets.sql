-- Staging: one row per ticket. Cleaning and type-casting only.
-- priority casing is fixed (high / High -> High, URGENT -> Urgent).
-- status casing is fixed (Closed -> closed). closed_at stays NULL for open tickets.
with source as (
    select * from {{ source('clouddesk_raw', 'tickets') }}
)

select
    ticket_id,
    account_id,
    safe_cast(nullif(opened_at, '') as timestamp)        as opened_at,
    safe_cast(nullif(closed_at, '') as timestamp)        as closed_at,
    initcap(trim(priority))                              as priority,
    trim(category)                                       as category,
    lower(trim(status))                                  as status,
    safe_cast(nullif(updated_at, '') as timestamp)       as updated_at
from source
