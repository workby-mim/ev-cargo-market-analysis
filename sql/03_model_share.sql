WITH labeled AS (
  SELECT
    CASE
      WHEN month BETWEEN 6 AND 8 THEN 'before (Jun-Aug)'
      WHEN month BETWEEN 9 AND 11 THEN 'after (Sep-Nov)'
    END AS period,
    sea,
    competitor_a,
    competitor_b
  FROM model_monthly
  WHERE year = 2024
), period_sum AS (
  SELECT
    period,
    SUM(sea) AS sea,
    SUM(competitor_a) AS competitor_a,
    SUM(competitor_b) AS competitor_b
  FROM labeled
  WHERE period IS NOT NULL
  GROUP BY period
)

SELECT
  period,
  sea,
  competitor_a,
  competitor_b,
  sea + competitor_a + competitor_b AS total,
  ROUND(sea / (sea + competitor_a + competitor_b), 3) AS sea_share
FROM period_sum
ORDER BY period DESC
