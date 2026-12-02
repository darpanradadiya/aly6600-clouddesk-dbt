-- Mart: account dimension. One row per account. Thin, query-ready.
select
    account_id,
    company_name,
    industry,
    region,
    signup_date,
    customer_status,
    total_subscriptions,
    active_subscriptions,
    active_mrr,
    user_count,
    admin_count
from {{ ref('int_account_summary') }}
