-- Question: Is the link between onboarding and payment true on each device?
WITH user_flags AS (
  SELECT
    u.device_type,
    CASE WHEN u.user_id IN (SELECT user_id FROM events WHERE event_name = 'onboarding_completed')
         THEN 'Completed' ELSE 'Not completed' END AS onboarding,
    CASE WHEN u.user_id IN (SELECT user_id FROM subscriptions)
         THEN 1 ELSE 0 END AS is_paid
  FROM users u
)
SELECT
  device_type,
  onboarding,
  COUNT(*) AS users,
  SUM(is_paid) AS paying_users,
  ROUND(100.0 * SUM(is_paid) / COUNT(*), 1) AS conversion_rate
FROM user_flags
GROUP BY device_type, onboarding
ORDER BY device_type, onboarding;
