-- Business rule (SCD Type 2): each subscription has exactly one current row.
-- The current row is the one with dbt_valid_to = NULL.
-- Any row returned here is a failure.
-- Why it matters: a report that joins on the current version would count a
-- subscription twice if two rows were open, doubling its MRR.
select
    subscription_id,
    count(*) as current_rows
from {{ ref('snap_subscriptions') }}
where dbt_valid_to is null
group by subscription_id
having count(*) <> 1
