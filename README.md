# Olist-Revenue-Analysis
Revenue analysis on olist e-commerce dataset (PostgreSQL + Power BI + python)
## Pareto analysis (80/20)
**Question:** **Which product categories bring 80% of total revenue?**

**Key Findings:** 17 out of 74 Categories Bring ~80 % of total revenue.

**Methodology:** 
 -Aggregating revenue by product category (SUM)
 -Sorting categories by revenue (ORDER BY)
 -Calculating cumulative revenue using window functions (SUM() OVER)
 -Calculating cumulative revenue percentage to identify the categories contributing to approximately 80% of total revenue
 
**Scope:**
- Delivered orders only, 2017-2018 (2016 excluded as only 4 months data are available)
- Revenue = item price, freight cost is excluded.
  
**Files:**
- [`pareto_analysis.sql`](pareto_analysis.sql): the full postgreSQL query
- [`pareto_chart.png`](pareto_chart.png): Pareto chart in  Power BI

## Price-Volume-Mix (PVM) analysis

**Question:** **What drove the revenue growth between 2017 and 2018?**

**Key Findings of Top 5:** (Jan-Aug, 2018 vs 2017):

- Health_Beauty: Revenue increased by 512K (210%) from previous year. Sales volume (+374K) was the primary driver to positive revenue. Favourable mix effect (+168k) increased the revenue as the product mix increased by 2.38 pp. However, price effect(-30K) partially offset this gain.
- Watches_Gifts: Revenue increased by 487K (242%). The key driver was the positive mix effect (+600K) as the product mix improved by 2.65 pp. Volume effect (+288K) also contributed positively, while the price effect (-401K) partially offset the overall revenue.
- Bed_Bath_Table: Revenue increased by 278K (109%). Sales volume (+300K) was the main driver. Negative price effect (-18k) and unfavourable mix effect (-4k) partially reduced the revenue growth as product mix decreased by 0.62 pp.
- Sports Leisure: Revenue increased by 300k (139%) from previous year. The primary driver was sales volume (+317k). Positive price effect (+10k) also contributed to the revenue gain. However, negative mix effect (-27k) reduced the revenue gain as the product mix declined by 0.59 pp.
- Computer Accessories: Revenue Increased by 282k (131%). Volume effect (+270k) was the main driver, supported by. the favourable mix effect (+123k)  as unit share rose by 1.01 pp. The negative price effect (-111k) partially offset the gain.

**Methodology:**

- Compared 2018 with 2017 (Jan-Aug) for each category and month
- Price effect = 2018 qty x (2018 avg price - 2017 avg price)
- Volume effect = (expected qty - 2017 qty) x 2017 avg price
- Mix effect = (2018 qty - expected qty) x 2017 avg price
- Expected qty = the category's 2017 share of monthly units x total 2018 monthly units
- New effect = revenue from category-months with no 2017 sales
- Lost effect = 2017 revenue from category-months with no 2018 sales
- Checked the result: price + volume + mix + new - lost = actual revenue change

**Scope:**

Delivered orders only
Revenue = item price, freight cost is excluded
Months 1-8 only, because 2018 data ends in August (fair comparison)
New and lost are counted per category and month

**Files:**
- [`price_volume_mix.sql`](price_volume_mix.sql): the full PostgreSQL query
- ![PVM charts](price_volume_mix.mp4): the full analysis selecting category from slicer
- [`price_volume_mix_analysis.png`](price_volume_mix_analysis.png): price-volume-mix analysis charts in Power BI


![see the video of full analysis selecting category from slicer](price_volume_mix.mp4)
![PVM charts](price_volume_mix_analysis.png)

**Question**:**What are the top 5 categories in terms of revenue?**

**Key Findings of Top 5:**
- Top 5 categories are-health_beauty, watches_gifs, bed_beath_table, sports_leisure and computer_accessories
- For overall 2 years, Health_Beauty generated largest revenue (1.23M)
- Watches_Gifts became the second largest one (1.16m), while computer_accessories (0.89m) was 5th among top 5
 
**Question**:**What are the top 5 categories in terms of quantity sold?**
**Key Findings of Top 5:**
- Top 5 categories are- bed_bath_table, health_beauty, sports_leisure, furniture_decor, computer_accessories
- Bed_bath_table sold highest quantity (10.9k)  where health_beauty was 2nd position (9.4k) among all Categories.
- 5th category sold 7.6k quantities.
  
**Overall Findings:** Since the average revenue per unit of health_beauty (130.50) was higher than bed_bath_table (93.47), health_beauty was top revenue generator and bed_bath_table was the top quantity sold category.

**Files**
- [`Top 5 categories and Monthly_revenue`](Top_5_categories&monthly_revenue.sql): full postgresql query. For monthly revenue trend and revenue growth charts, I used powerbi Dax
- [`charts`](overview_page.PNG): The overview Page in powerbi
 
**Tools**

Python (only for data cleaning), PostgreSQL, Power BI

**Dataset:** Olist Brazilian E-Commerce (Kaggle)
  ## Upcoming
  - Full Power BI dashboard
  


 
