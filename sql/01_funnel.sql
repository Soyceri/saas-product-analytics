-- Question: At which step do we lose users?
-- Note: counts unique users per action; it does not check the order of the steps.
SELECT
  COUNT(DISTINCT u.user_id) AS signed_up,
  COUNT(DISTINCT e.user_id) FILTER (WHERE e.event_name = 'onboarding_completed') AS onboarded,
  COUNT(DISTINCT e.user_id) FILTER (WHERE e.event_name = 'project_created') AS created_project,
  COUNT(DISTINCT e.user_id) FILTER (WHERE e.event_name = 'task_created') AS created_task,
  COUNT(DISTINCT e.user_id) FILTER (WHERE e.event_name = 'member_invited') AS invited_member,
  COUNT(DISTINCT e.user_id) FILTER (WHERE e.event_name = 'checkout_started') AS started_checkout
FROM users u
LEFT JOIN events e ON u.user_id = e.user_id;
