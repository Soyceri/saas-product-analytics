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

## 3. Users who finish onboarding pay more often
| Onboarding | Users | Paying users | Conversion rate |
|---|---|---|---|
| Completed | 5,305 | 617 | 11.6% |
| Not completed | 2,695 | 113 | 4.2% |

This is a correlation. It does not prove that onboarding causes payment: more interested users may be more likely to do both. An A/B test is needed. Query: `sql/03_conversion_by_onboarding.sql`

The link holds on both devices:

| Device | Completed | Not completed |
|---|---|---|
| Desktop | 12.3% | 4.5% |
| Mobile | 9.6% | 3.9% |

On each device, users who finish onboarding convert about 2.5 to 3 times more often. Query: `sql/04_conversion_by_device_and_onboarding.sql`
