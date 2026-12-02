-- Intermediate: one row per account. Reshapes three staging models into one.
-- Subscriptions and users are rolled up to the account grain, then joined.
-- Outlier MRR (99999) is left out of revenue so it cannot inflate any total.
with accounts as (
    select * from {{ ref('stg_accounts') }}
),

subscriptions as (
    select
        account_id,
        count(*)                                                       as total_subscriptions,
        countif(status = 'active')                                     as active_subscriptions,
        sum(if(status = 'active' and not is_mrr_outlier, mrr, 0))      as active_mrr,
        countif(is_mrr_outlier)                                        as outlier_mrr_rows
    from {{ ref('stg_subscriptions') }}
    group by account_id
),

users as (
    select
        account_id,
        count(*)                                                       as user_count,
        countif(role = 'admin')                                        as admin_count
    from {{ ref('stg_users') }}
    group by account_id
)

select
    a.account_id,
    a.company_name,
    a.industry,
    a.region,
    a.signup_date,
    coalesce(s.total_subscriptions, 0)                                 as total_subscriptions,
    coalesce(s.active_subscriptions, 0)                                as active_subscriptions,
    coalesce(s.active_mrr, 0)                                          as active_mrr,
    coalesce(s.outlier_mrr_rows, 0)                                    as outlier_mrr_rows,
    coalesce(u.user_count, 0)                                          as user_count,
    coalesce(u.admin_count, 0)                                         as admin_count,
    case
        when coalesce(s.active_subscriptions, 0) > 0 then 'Active'
        when coalesce(s.total_subscriptions, 0) > 0  then 'Churned'
        else 'No subscription'
    end                                                                as customer_status
from accounts a
left join subscriptions s on a.account_id = s.account_id
left join users u         on a.account_id = u.account_id
