WITH yearly AS (
  SELECT
    year,
    SUM(diesel) AS diesel,
    SUM(lpg) AS lpg,
    SUM(ev) AS ev
  FROM fuel_monthly
  WHERE month BETWEEN 3 AND 7
    AND year IN (2023, 2024)
  GROUP BY year
)

SELECT
  year,
  diesel,
  lpg,
  ev,
  ROUND(diesel / LAG(diesel) OVER (ORDER BY year) - 1, 3) AS diesel_yoy,
  ROUND(lpg / LAG(lpg) OVER (ORDER BY year) - 1, 3) AS lpg_yoy,
  ROUND(ev / LAG(ev) OVER (ORDER BY year) - 1, 3) AS ev_yoy
FROM yearly
ORDER BY year
