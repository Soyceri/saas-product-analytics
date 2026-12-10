-- Question: Does onboarding completion differ by device?
SELECT
  u.device_type,
  COUNT(DISTINCT u.user_id) AS signed_up,
  COUNT(DISTINCT e.user_id) AS onboarded,
  ROUND(100.0 * COUNT(DISTINCT e.user_id) / COUNT(DISTINCT u.user_id), 1) AS onboarding_rate
FROM users u
LEFT JOIN events e
  ON u.user_id = e.user_id AND e.event_name = 'onboarding_completed'
GROUP BY u.device_type;
