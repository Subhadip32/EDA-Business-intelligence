# EDA-Business-intelligence/ E‑commerce EDA & Business Intelligence Dashboard

**Project type:** Internship task (Exploratory Data Analysis + SQL + Dashboard mock‑up)  
**Data source:** Single `orders` table (7 columns: order_id, user_id, order_date, product_id, quantity, revenue, discount)  
**Time period:** January – June 2026  
**Total revenue:** $9,069  
**Small tested file**

---

## 📌 Objective

To uncover patterns, trends, and relationships within order data using **SQL only**, then build a static executive dashboard with KPIs, monthly trends, and discount impact analysis.

---

## 🛠️ Tools Used

- **SQL** + **DB** Browser for SQL (all queries tested)  
- **Google Slides** for dashboard mock‑up (exported as PDF)
- **Power Point** for creating animation
- **GitHub** for version control  

---

## 📊 SQL Queries (7 business questions)

All queries are in the `/sql_queries` folder. Below is a summary:

| # | Question | SQL Feature |
|---|----------|--------------|
| 1 | Top 5 product IDs by revenue | `GROUP BY`, `SUM`, `ORDER BY DESC` |
| 2 | Monthly revenue trend | `str_to_date`, aggregation |
| 3 | Average order value (AOV) by month | `AVG`, `GROUP BY` |
| 4 | Revenue distribution by discount level | `GROUP BY discount` |
| 5 | Month‑over‑month revenue growth | CTE + `LAG()` window function |
| 6 | Highest revenue month vs highest AOV month | `SUM` vs `AVG` subqueries |
| 7 | Orders with revenue > $150 | `WHERE` + filtering |

**Key advanced query (Q5):**
```SQL
WITH monthly_stats AS (
  SELECT str_to_time('%Y-%m', order_date) AS month,
         SUM(revenue) AS total_revenue,
         AVG(revenue) AS aov
  FROM orders
  GROUP BY month
)
SELECT month, total_revenue, aov,
       LAG(total_revenue) OVER (ORDER BY month) AS prev_revenue,
       ROUND((total_revenue - LAG(total_revenue) OVER (ORDER BY month)) / 
             LAG(total_revenue) OVER (ORDER BY month) * 100, 2) AS growth_pct
FROM monthly_stats;
