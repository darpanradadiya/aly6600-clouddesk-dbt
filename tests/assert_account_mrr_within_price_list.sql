-- Business rule: an account cannot earn more per month than its active
-- subscriptions allow. The highest real plan price is 4999, so
-- active_mrr must be at most active_subscriptions * 4999.
-- Any row returned here is a failure.
-- Why it matters: 17 raw subscriptions carry MRR = 99999. If the outlier
-- flag in staging stopped working, one such row would add about 100,000 to
-- an account's monthly revenue in dim_account. This test catches that leak.
select
    account_id,
    active_subscriptions,
    active_mrr
from {{ ref('dim_account') }}
where active_mrr > active_subscriptions * 4999
