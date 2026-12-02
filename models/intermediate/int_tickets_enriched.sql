-- Intermediate: one row per ticket, with the derived fields the fact needs.
-- Resolution time is closed_at minus opened_at. It stays NULL for open tickets.
with tickets as (
    select * from {{ ref('stg_tickets') }}
)

select
    ticket_id,
    account_id,
    opened_at,
    closed_at,
    date(opened_at)                                          as opened_date,
    date(closed_at)                                          as closed_date,
    priority,
    category,
    status,
    status in ('closed', 'resolved')                         as is_closed,
    timestamp_diff(closed_at, opened_at, hour)               as resolution_hours
from tickets
