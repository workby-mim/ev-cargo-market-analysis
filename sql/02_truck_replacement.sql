WITH yearly AS (
  SELECT
    year,
    SUM(new) AS new_cnt,
    SUM(deregistered) AS dereg_cnt
  FROM truck_monthly
  WHERE month BETWEEN 3 AND 7
  GROUP BY year
)

SELECT
  year,
  new_cnt,
  dereg_cnt,
  ROUND(new_cnt / dereg_cnt, 3) AS new_per_dereg,
  ROUND(new_cnt / LAG(new_cnt) OVER (ORDER BY year) - 1, 3) AS new_yoy
FROM yearly
ORDER BY year
