# Brazilian E-Commerce: End-to-End Business Intelligence & Logistics Analysis

## Project Overview
This project performs a comprehensive analysis of the **Olist E-Commerce dataset**, focusing on identifying growth drivers, operational bottlenecks, and customer behavior. As a Business Analyst, I have transformed raw transactional data into high-level business metrics to drive data-informed decision-making.

## Dataset 
Due to file size limitations, the raw data is not hosted in this repository. You can download the full Brazilian E-Commerce Public Dataset by Olist directly from https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Data Architecture
The project utilizes a **Star Schema** design to optimize for analytical queries. I developed several dimension and fact tables to normalize the data and ensure high performance:

*   **Fact Tables:** `fact_order_items`, `fact_orders_fixed`
*   **Dimension Tables:** `dim_customers`, `dim_products`, `dim_sellers`
*   **Supporting Tables:** `order_payments`, `order_reviews`, `geolocation`, `product_category_translation`

## Analytical Framework (SQL Views)
I have engineered a suite of SQL Views to automate the extraction of key performance indicators (KPIs). These views are structured to be connected directly to BI tools like Tableau or Power BI.

### 1. Revenue & Growth Metrics
*   `view_total_revenue`: Aggregate top-line revenue.
*   `view_mon_rev_trend`: Analysis of monthly revenue growth to identify seasonality.
*   `view_product_revenue` & `view_catwise_revenue`: Identification of high-performing inventory categories.
*   `view_statewise_revenue`: Geographic sales distribution to assist in regional marketing strategy.

### 2. Customer Behavior & Retention
*   `view_cohort_analysis`: Measuring customer retention and lifecycle value over time.
*   `view_clv` (Customer Lifetime Value): Identifying high-value segments for targeted loyalty programs.
*   `view_aov` (Average Order Value): Tracking consumer spending patterns.
*   `view_customer_type`: Segmenting the user base to distinguish new vs. returning customers.

### 3. Operational & Logistics Efficiency
*   `view_avg_del_time` & `view_del_time_bucket`: Monitoring fulfillment speed and lead times.
*   `view_late_del_per`: Calculating the percentage of late deliveries to identify logistics friction.
*   `view_delay_rating`: Analyzing the correlation between delivery delays and customer satisfaction scores.

### 4. Risk & Marketplace Health
*   `view_canc_rate`: Tracking order cancellation rates to mitigate revenue leakage.
*   `view_avg_rating`: General marketplace sentiment and product quality monitoring.
*   `view_top_seller`: Ranking vendors based on volume and service quality.

## Technical Skills Demonstrated
*   **Database Design:** Implementing Fact/Dimension tables for structured reporting.
*   **Advanced Querying:** Use of window functions for ranking, CTEs for modularity, and complex joins across 8+ tables.
*   **Business Logic Automation:** Creating reusable Views to simplify complex calculations for non-technical stakeholders.
*   **Data Cleaning:** Addressing timestamp inconsistencies and handling null values in payment and delivery data.

## Business Insights Summary
*   **Logistics:** High correlation found between delivery delays (`view_late_del_per`) and lower NPS scores (`view_delay_rating`).
*   **Sales:** Identified specific "Peak Months" (`view_peak_months`) that require increased inventory and seller support.
*   **Retention:** Developed a cohort analysis model to track how many months a user stays active after their first purchase.
