WITH yearly AS (
  SELECT
    year,
    SUM(CASE WHEN fuel = 'diesel' THEN cnt ELSE 0 END) AS diesel,
    SUM(CASE WHEN fuel = 'lpg' THEN cnt ELSE 0 END) AS lpg,
    SUM(CASE WHEN fuel = 'ev' THEN cnt ELSE 0 END) AS ev,
    SUM(cnt) AS total
  FROM small_truck_monthly
  GROUP BY year
)

SELECT
  year,
  diesel,
  lpg,
  ev,
  total,
  ROUND(ev / total, 3) AS ev_share
FROM yearly
ORDER BY year
