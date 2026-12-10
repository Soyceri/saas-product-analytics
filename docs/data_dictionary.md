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
| onboarding_completed | User finished the setup |
| project_created | User created a project |
| task_created | User added a task |
| task_completed | User completed a task |
| member_invited | User invited a teammate |
| report_viewed | User viewed a report page |
| integration_connected | User connected another tool |
| upgrade_page_viewed | User viewed the paid plans page |
| checkout_started | User started the payment process |

Signups and subscriptions are not stored as events; they come from the `users` and `subscriptions` tables.
