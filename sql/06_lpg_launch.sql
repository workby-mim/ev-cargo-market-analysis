SELECT
  year,
  month,
  SUM(CASE WHEN fuel = 'diesel' THEN cnt ELSE 0 END) AS diesel,
  SUM(CASE WHEN fuel = 'lpg' THEN cnt ELSE 0 END) AS lpg
FROM small_truck_monthly
WHERE model IN ('porter', 'bongo')
  AND year = 2023
  AND month >= 9
GROUP BY year, month
ORDER BY month
