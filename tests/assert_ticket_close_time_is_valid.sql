-- Business rule: a ticket's close time must match its status.
--   closed or resolved  -> closed_at must exist
--   open                -> closed_at must be NULL
--   closed_at can never be before opened_at
-- Any row returned here is a failure.
-- Why it matters: resolution_hours = closed_at - opened_at. A missing or early
-- closed_at gives a NULL or negative resolution time, and the average
-- resolution time in fct_tickets would be wrong.
select
    ticket_id,
    status,
    opened_at,
    closed_at
from {{ ref('fct_tickets') }}
where (is_closed and closed_at is null)
   or (not is_closed and closed_at is not null)
   or closed_at < opened_at
