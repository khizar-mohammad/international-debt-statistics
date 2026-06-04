-- Count the total number of distinct countries present in the dataset
SELECT COUNT(DISTINCT country_name) AS total_distinct_countries
FROM international_debt;

-- Identify the country carrying the highest total debt across all indicators
SELECT country_name, SUM(debt) AS total_debt
FROM international_debt
GROUP BY country_name
ORDER BY total_debt DESC
LIMIT 1;

-- Identify the country with the lowest principal repayments (indicator: DT.AMT.DLXF.CD)
SELECT country_name, indicator_name, SUM(debt) AS lowest_repayment
FROM international_debt
WHERE indicator_code = 'DT.AMT.DLXF.CD'
GROUP BY country_name, indicator_name
ORDER BY lowest_repayment
LIMIT 1;