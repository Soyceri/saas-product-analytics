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
