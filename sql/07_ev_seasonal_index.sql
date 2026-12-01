WITH monthly AS (
  SELECT
    year,
    month,
    SUM(cnt) AS ev_cnt
  FROM small_truck_monthly
  WHERE fuel = 'ev'
  GROUP BY year, month
), indexed AS (
  SELECT
    year,
    month,
    ev_cnt / AVG(ev_cnt) OVER (PARTITION BY year) AS idx  -- 해당 연도 월평균 = 1
  FROM monthly
)

SELECT
  month,
  ROUND(AVG(idx), 2) AS seasonal_index  -- 2021~2023년 평균
FROM indexed
GROUP BY month
ORDER BY month
