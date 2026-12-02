-- Mart: ticket fact. Grain = one row per support ticket.
-- Keys link to dim_account and dim_date. closed_date_key is NULL while open.
select
    ticket_id,
    account_id,
    cast(format_date('%Y%m%d', opened_date) as int64)      as opened_date_key,
    cast(format_date('%Y%m%d', closed_date) as int64)      as closed_date_key,
    priority,
    category,
    status,
    is_closed,
    opened_at,
    closed_at,
    resolution_hours,
    1                                                      as ticket_count
from {{ ref('int_tickets_enriched') }}
