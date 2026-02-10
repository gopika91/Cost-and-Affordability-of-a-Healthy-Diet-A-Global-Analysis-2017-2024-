# Cost-and-Affordability-of-a-Healthy-Diet-A-Global-Analysis-2017-2024-
Global analysis of healthy diet cost and affordability using FAO data, with SQL cleaning and a Google Sheets dashboard.

## Project Overview
This project analyzes the global cost and affordability of healthy diets using the FAO Cost and Affordability of a Healthy Diet (CAHD) dataset. The study explores how diet costs and affordability have evolved over time, identifies countries facing the greatest challenges, and highlights disparities between price levels and purchasing power.
## Objectives
- Examine global trends in the cost of a healthy diet (2017–2024)
- Analyze trends in diet unaffordability over time  
- Identify countries with the highest and lowest healthy diet costs  
- Compare countries by percentage vs. absolute number of people unable to afford a healthy diet  
- Build an interactive dashboard in Google Sheets for exploratory analysis  

## Data Source
- **FAO Cost and Affordability of a Healthy Diet (CAHD)** dataset via the World Bank Data platform  

Key indicators used:
- Cost of a healthy diet (PPP $ per person per day)
- Percentage of population unable to afford a healthy diet
- Number of people unable to afford a healthy diet (million)

## Tools Used
- **MySQL** – Data cleaning, transformation, and reshaping  
- **Google Sheets** – Analysis, pivot tables, and visualization  

## Methodology
1. Imported and cleaned raw data in MySQL  
2. Reshaped data into a wide format and removed irrelevant columns  
3. Handled missing values and standardized key indicators  
4. Exported cleaned data to Google Sheets  
5. Built pivot tables and helper sheets for analysis  
6. Created an interactive dashboard with KPI cards, charts, and slicers  

## Key Insights
- The global cost of a healthy diet has increased steadily from 2017 to 2024.  
- A large share of the global population remains unable to afford healthy diets, with little improvement over time.  
- High diet cost does not always mean high unaffordability — income levels matter.  
- Low-income countries, especially in Sub-Saharan Africa, face the most severe unaffordability.  
- Highly populous countries account for the largest number of people unable to afford healthy diets.

## Recommendations
- Reduce nutritious food prices through subsidies and improved local production  
- Expand income support and food assistance programs  
- Prioritize high-impact countries (high % unaffordability + large populations)  
- Improve data coverage and reduce missing values  
- Promote affordable, nutritious food alternatives  

##  Google Sheets Dashboard
**[View the Interactive Dashboard]https://docs.google.com/spreadsheets/d/1kL_9zTPS56umD8WIusqiKLl-Qf3doKOjNXpFhF3U9YA/edit?usp=sharing 
