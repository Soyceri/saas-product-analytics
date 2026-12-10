# Data Dictionary

The data in this project is **synthetic**.

## users
One row per registered user.

| Column | Type | Description | Example values |
|---|---|---|---|
| user_id | VARCHAR (primary key) | Unique user ID | U00001 |
| signup_date | DATE | Registration date | 2026-03-03 |
| country | VARCHAR | User's country | Finland, Sweden, Germany |
| acquisition_channel | VARCHAR | How the user found the product | Organic Search, Paid Ads, Referral, LinkedIn |
| device_type | VARCHAR | Device used at signup | Desktop, Mobile |
| company_size | VARCHAR | Number of people in the user's company | 1-10, 11-50, 51-200 |
| user_role | VARCHAR | Role at work | Founder, Manager, Employee |

Names and email addresses are not included because the analysis does not need them.

## events
One row per user action. `user_id` links to `users` (one user, many events).

| Column | Type | Description | Example values |
|---|---|---|---|
| event_id | VARCHAR (primary key) | Unique event ID | E0000001 |
| user_id | VARCHAR (foreign key) | User who performed the action | U00001 |
| event_time | TIMESTAMP | Date and time of the action | 2026-03-04 09:15:00 |
| event_name | VARCHAR | Type of action (see below) | project_created |
| platform | VARCHAR | Device used for the action | Desktop, Mobile |

### event_name values

| Value | Meaning |
|---|---|
| session_start | User opened the app |
| onboarding_completed | User finished the setup (the setup can be skipped) |
| project_created | User created a project |
| task_created | User added a task |
| task_completed | User completed a task |
| member_invited | User invited a teammate |
| report_viewed | User viewed a report page |
| integration_connected | User connected another tool |
| upgrade_page_viewed | User viewed the paid plans page |
| checkout_started | User started the payment process |

Signups and subscriptions are not stored as events; they come from the `users` and `subscriptions` tables.

## subscriptions
One row per paid subscription period. Free users have no rows. `user_id` links to `users`, `plan_id` links to `plans`.

| Column | Type | Description | Example values |
|---|---|---|---|
| subscription_id | VARCHAR (primary key) | Unique subscription ID | S00001 |
| user_id | VARCHAR (foreign key) | Subscriber | U00001 |
| plan_id | VARCHAR (foreign key) | Chosen plan | P01 |
| start_date | DATE | Start of this period | 2026-03-20 |
| end_date | DATE | End of this period; empty if still active | 2026-07-20 |
| mrr_eur | DECIMAL(10,2) | Monthly recurring revenue (yearly price / 12 for annual billing) | 9.00 |
| cancel_reason | VARCHAR | Reason given when the user cancels; otherwise empty | Too expensive |

Rules:
- A plan change closes the current row (`end_date` set, `cancel_reason` empty) and opens a new row.
- A cancellation has both `end_date` and `cancel_reason`.

## payments
One row per payment attempt. `subscription_id` links to `subscriptions` (one subscription, many payments).

| Column | Type | Description | Example values |
|---|---|---|---|
| payment_id | VARCHAR (primary key) | Unique payment ID | PAY000001 |
| subscription_id | VARCHAR (foreign key) | Subscription being paid | S00001 |
| payment_date | DATE | Date of the attempt | 2026-03-20 |
| amount_eur | DECIMAL(10,2) | Amount | 9.00 |
| status | VARCHAR | Result | succeeded, failed, refunded |

## plans
The price list (fictional prices). The free tier has no row because free users have no subscription.

| plan_id (primary key) | plan_name | billing_cycle | price_eur |
|---|---|---|---|
| P01 | Pro | monthly | 9.00 |
| P02 | Pro | annual | 90.00 |
| P03 | Business | monthly | 19.00 |
| P04 | Business | annual | 190.00 |

Column types: `plan_id`, `plan_name`, `billing_cycle` are VARCHAR; `price_eur` is DECIMAL(10,2).

## Data period and quality
- Period: 2025-06-01 to 2026-11-30 (18 months).
- The CSV files are raw data and may contain quality issues (for example duplicates or missing values). They are checked and cleaned before the analysis.
