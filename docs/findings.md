# Findings

The data is synthetic; findings describe this dataset only.

## 1. About one in three users does not finish onboarding
8,000 users signed up and 5,305 completed onboarding (66.3%). Query: `sql/01_funnel.sql`

## 2. Onboarding completion is much lower on mobile
| Device at signup | Signed up | Onboarded | Rate |
|---|---|---|---|
| Desktop | 5,416 | 3,987 | 73.6% |
| Mobile | 2,584 | 1,318 | 51.0% |

The gap is 22.6 percentage points. The data shows the difference, not its cause. Query: `sql/02_onboarding_by_device.sql`
