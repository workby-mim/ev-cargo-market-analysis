SELECT
  year,
  month,
  sea,
  competitor_a,
  competitor_b,
  sea + competitor_a + competitor_b AS total,
  ROUND(sea / NULLIF(sea + competitor_a + competitor_b, 0), 3) AS sea_share
FROM model_monthly
ORDER BY year, month
