SELECT
  region,
  ROUND(AVG(AveragePrice), 2) AS avg_price,
  COUNT(*) AS records
FROM
  `project-088717b9-cd69-4181-b5b.avocado_data.avocado_prices`
GROUP BY
  region
ORDER BY
  avg_price DESC
LIMIT 10;
