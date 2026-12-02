-- Mart: date dimension. One row per day, from the first ticket to the last close.
-- Built from the ticket dates, so it always covers the fact table.
with bounds as (
    select
        min(opened_date)                                   as first_day,
        greatest(max(opened_date), max(closed_date))       as last_day
    from {{ ref('int_tickets_enriched') }}
),

days as (
    select d
    from bounds, unnest(generate_date_array(first_day, last_day)) as d
)

select
    cast(format_date('%Y%m%d', d) as int64)                as date_key,
    d                                                      as full_date,
    format_date('%A', d)                                   as day_name,
    extract(dayofweek from d) in (1, 7)                    as is_weekend,
    extract(month from d)                                  as month_num,
    format_date('%B', d)                                   as month_name,
    extract(quarter from d)                                as quarter,
    extract(year from d)                                   as year
from days
