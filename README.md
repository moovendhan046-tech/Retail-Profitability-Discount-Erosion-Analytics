Retail Profitability & Discount Margin Erosion Analytics

Tech Stack: SQL (Data Cleaning, Date Parsing, Conditional Aggregation) • Power BI (DAX, Single-Page Executive Reporting) • CSV / Excel

1. Executive Summary

An end-to-end retail profitability and pricing efficiency analysis designed to uncover revenue leaks, loss-making products, and the exact discount threshold that erodes net operating margins. Across $2.27M in total revenue and 5,000+ orders (37K units sold), this single-page executive report evaluates profitability across customer segments, cities, sub-categories, and promotional discount tiers.

2. Executive Dashboard Overview

<img width="603" height="453" alt="image" src="https://github.com/user-attachments/assets/610f50d7-230f-445c-bd85-8129ac446bce" />



3. Key Business Insights & Findings

• Overall Financial Snapshot: Generated $2.27M in total revenue and $282.86K in net profit (~12.46% overall profit margin) across 5K orders and 37K units sold, while isolating ~2K loss-making order instances for pricing review.
• Discount Breakpoint at 20% (Core Finding): Orders with 0% discount generate $320K+ in profit, and promotional tiers up to 20% remain profitable. Once discounts exceed 30%, every tier turns net-negative, driving cumulative operating losses across heavily discounted orders (30%–80%).
• Product Profit vs. Loss Drivers:
	• Top Profit Contributors: High-ticket office equipment leads net profit, topped by the Canon imageCLASS 2200 Advanced Copier ($25.2K profit) and Fellowes PB500 Binding Machine ($7.8K profit).
	• Top Loss-Making Items: Heavily discounted printers and machines—led by the Cubify CubeX 3D Printer Double Head Print (-$9.24K loss) and Lexmark MX611dhe Monochrome Laser Printer (-$4.59K loss)—significantly erode category margins.
• Segment, Sub-Category & Geographic Performance:
	• Customer Segments: Compares revenue scale vs. net profitability across Consumer, Corporate, and Home Office segments, supported by annual sales and profit margin % trend tracking.
	• Sub-Categories & Top Cities: Identifies Phones and Chairs as top revenue-generating sub-categories, with New York City, Los Angeles, and Seattle leading city-level sales volume.

4. Data Preparation & SQL Engineering

Before building the single-page Power BI report, raw transactional data was audited and transformed in SQL:
• Date & Type Standardization: Resolved string-to-date parsing inconsistencies using STR_TO_DATE on Order Date and Ship Date for accurate annual trend analysis.
• Null Auditing & Conditional Logic: Handled missing values and separated profitable vs. loss-making transactions using CASE WHEN and HAVING conditional aggregations.
• Product & Geographic Ranking: Wrote SQL grouping and ORDER BY queries to rank top/bottom profit contributors, discount-tier impacts, and top-performing cities.

5. Actionable Business Recommendations

1. Cap Standard Promotional Discounts at 20%: Require managerial approval for discounts above 20%, as historical performance shows 30%+ tiers consistently generate net losses.
2. Audit Pricing on High-Loss SKUs: Review supplier costs and promotional eligibility for recurring loss-making printers and machines to eliminate unit-level margin drain.
3. Prioritize High-Margin Sub-Categories & Top Metro Markets: Focus inventory and marketing allocation on high-margin office equipment lines and top-performing metro hubs.

6. Repository Contents

• SQL_Files/ — Data cleaning, date conversion, discount-tier aggregation, and product/city ranking SQL scripts.
• PowerBi_Dashboard/ — Single-page Power BI report (.pbix) and exported executive dashboard visual.
