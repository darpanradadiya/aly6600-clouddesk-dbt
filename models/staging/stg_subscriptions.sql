-- Staging: one row per subscription. Cleaning and type-casting only.
-- status casing is fixed (active / Active -> active).
-- MRR of 99999 is above every real price (49 to 4999), so it is flagged, not deleted.
with source as (
    select * from {{ source('clouddesk_raw', 'subscriptions') }}
)

select
    subscription_id,
    account_id,
    trim(plan)                                           as plan,
    seats,
    mrr,
    mrr > 4999                                           as is_mrr_outlier,
    lower(trim(status))                                  as status,
    safe_cast(nullif(started_at, '') as date)            as started_at,
    safe_cast(nullif(updated_at, '') as timestamp)       as updated_at
from source
