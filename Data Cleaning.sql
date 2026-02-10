CREATE DATABASE healthy_diet_project;
USE healthy_diet_project;

-- Inspecting the data:
SELECT * FROM fao_cahd LIMIT 20;

-- Understanding indicators:
SELECT DISTINCT INDICATOR_LABEL
FROM fao_cahd;

-- Checking for missing values
SELECT COUNT(*) AS total_rows,
SUM(CASE WHEN OBS_VALUE IS NULL THEN 1 ELSE 0 END) AS missing_values
FROM fao_cahd;

-- Creating a working copy and dropping unnecessary columns
CREATE TABLE fao_cahd_clean AS
SELECT 
  REF_AREA_LABEL AS country,
  INDICATOR_LABEL,
  TIME_PERIOD AS year,
  OBS_VALUE AS value
FROM fao_cahd;

-- Checking the new table:
SELECT * FROM fao_cahd_clean LIMIT 10;

-- Checking for the distinct indicators
SELECT DISTINCT indicator_label from fao_cahd_clean;

-- Keeping only the indicators thats required for analysis:

CREATE TABLE fao_cahd_cleaned AS
SELECT *
FROM fao_cahd_clean
WHERE INDICATOR_LABEL IN (
 'Cost of a healthy diet (PPP dollar per person per day)',
 'Percentage of the population unable to afford a healthy diet (percent)',
 'Number of people unable to afford a healthy diet (million)',
 'Cost of fruits',
 'Cost of vegetables',
 'Cost of animal source foods'
);

-- Making sure all the required indicators are filtered:

SELECT DISTINCT INDICATOR_LABEL
FROM fao_cahd_cleaned;

-- Reshaping the table for analysis , making each indicator to be a column

CREATE TABLE fao_cahd_final AS
SELECT 
  country,
  year,

  MAX(CASE 
      WHEN INDICATOR_LABEL = 'Cost of a healthy diet (PPP dollar per person per day)'
      THEN value END) AS healthy_diet_cost,

  MAX(CASE 
      WHEN INDICATOR_LABEL = 'Percentage of the population unable to afford a healthy diet (percent)'
      THEN value END) AS unaffordable_prcnt,

  MAX(CASE 
      WHEN INDICATOR_LABEL = 'Number of people unable to afford a healthy diet (million)'
      THEN value END) AS unaffordable_number,

  MAX(CASE 
      WHEN INDICATOR_LABEL = 'Cost of fruits'
      THEN value END) AS cost_fruits,

  MAX(CASE 
      WHEN INDICATOR_LABEL = 'Cost of vegetables'
      THEN value END) AS cost_vegetables,

  MAX(CASE 
      WHEN INDICATOR_LABEL = 'Cost of animal source foods'
      THEN value END) AS cost_animal_food

FROM fao_cahd_cleaned
GROUP BY country, year;

-- checking the final table:
SELECT * FROM fao_cahd_final LIMIT 30;

SELECT *
FROM fao_cahd_final;


