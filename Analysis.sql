-- Checking how many countries and years are there
SELECT 
  COUNT(DISTINCT country) AS num_countries,
  COUNT(DISTINCT year) AS num_years
FROM fao_cahd_final;

-- Overall Summary of key Indicators:

SELECT 
  ROUND(AVG(healthy_diet_cost),2) AS avg_diet_cost,
  ROUND(MIN(healthy_diet_cost),2) AS min_diet_cost,
  ROUND(MAX(healthy_diet_cost),2) AS max_diet_cost,

  ROUND(AVG(unaffordable_prcnt),2) AS avg_unaffordable_prcnt,
  ROUND(MIN(unaffordable_prcnt),2) AS min_unaffordable_prcnt,
  ROUND(MAX(unaffordable_prcnt),2) AS max_unaffordable_prcnt,

  ROUND(AVG(cost_fruits),2) AS avg_fruit_cost,
  ROUND(AVG(cost_vegetables),2) AS avg_veg_cost,
  ROUND(AVG(cost_animal_food),2) AS avg_animal_cost
FROM fao_cahd_final;

-- 1) Top 10 countries with the HIGHEST healthy diet cost

SELECT 
country, 
ROUND(AVG(healthy_diet_cost),2) AS avg_diet_cost
FROM fao_cahd_final
GROUP BY country
ORDER BY avg_diet_cost DESC
LIMIT 10;

-- 2) Top 10 countries with the LOWEST healthy diet cost:
SELECT 
country,
ROUND(AVG(healthy_diet_cost),2) AS avg_diet_cost
FROM fao_cahd_final
GROUP BY country
ORDER BY avg_diet_cost ASC
LIMIT 10;

-- 3) Countries with the HIGHEST unaffordability (% of population)
SELECT 
country,
ROUND(AVG(unaffordable_prcnt),2) AS avg_unaffordable_prcnt
FROM fao_cahd_final
GROUP BY country
ORDER BY avg_unaffordable_prcnt DESC
LIMIT 10;

-- 4) Countries with the MOST PEOPLE unable to afford a healthy diet in Million:

SELECT 
country,
ROUND(AVG(unaffordable_number),2) AS avg_people_unaffordable
FROM fao_cahd_FINAL
GROUP BY country
ORDER BY avg_people_unaffordable DESC
LIMIT 10;

-- 5) Are expensive fruits linked to higher unaffordability?
SELECT 
country,
ROUND(AVG(cost_fruits),2) AS avg_fruit_cost,
ROUND(AVG(unaffordable_prcnt),2) AS avg_unaffordable_prcnt
FROM fao_cahd_final
GROUP BY country
ORDER BY avg_fruit_cost DESC
LIMIT 10;

-- 6) Are expensive vegetables linked to higher unaffordability?

SELECT 
country,
ROUND(AVG(cost_vegetables),2) AS avg_veg_cost,
ROUND(AVG(unaffordable_prcnt),2) AS avg_unaffordable_prcnt
FROM fao_cahd_final
GROUP BY country
ORDER BY avg_veg_cost DESC
LIMIT 10;

-- 7) Are expensive animal foods linked to higher unaffordability?

SELECT 
country,
ROUND(AVG(cost_animal_food),2) AS avg_animal_cost,
ROUND(AVG(unaffordable_prcnt),2) AS avg_unaffordable_prcnt
FROM fao_cahd_final
GROUP BY country
ORDER BY avg_animal_cost DESC
LIMIT 10;

-- 8) Global trend in healthy diet cost over time

SELECT 
year,
ROUND(AVG(healthy_diet_cost),2) AS global_avg_cost
FROM fao_cahd_final
GROUP BY year
ORDER BY year;

-- 9) Global trend in unaffordability over time
SELECT 
year,
ROUND(AVG(unaffordable_prcnt),2) AS global_avg_pct
FROM fao_cahd_final
GROUP BY year
ORDER BY year;

-- 10) Countries where diets are expensive and unaffordable:
SELECT 
country,
ROUND(AVG(healthy_diet_cost),2) AS avg_diet_cost,
ROUND(AVG(unaffordable_prcnt),2) AS avg_unaffordable_prcnt
FROM fao_cahd_final
GROUP BY country
HAVING AVG(healthy_diet_cost) > 
       (SELECT ROUND(AVG(healthy_diet_cost),2) FROM fao_cahd_final)
   AND AVG(unaffordable_prcnt) > 
       (SELECT ROUND(AVG(unaffordable_prcnt),2) FROM fao_cahd_final)
ORDER BY avg_unaffordable_prcnt DESC;