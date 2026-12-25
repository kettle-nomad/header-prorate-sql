WITH events AS (
  SELECT account_id, amount_cents, active_days, cycle_days
  FROM read_json_auto('headers.jsonl')
)
SELECT
  'account=' || account_id || ' prorated_cents=' ||
  CAST(ROUND(amount_cents * active_days / NULLIF(cycle_days, 0)) AS BIGINT) AS kv
FROM events
ORDER BY account_id;