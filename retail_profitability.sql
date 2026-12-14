---------------------------------------------------------------------------------------------------------
#Annual Profit Margin
------------------------------------------------------------------------------------------------------
SET SQL_Safe_Updates = 0;
UPDATE superstore 
SET `Order Date` = STR_TO_DATE(`order Date`, 
'%m/%d/%Y')

WHERE
    `Order Date` IS NOT NULL;
SET SQL_Safe_Updates = 1;
Select
Year(`Order Date`) As year,
Round(Sum(profit)/Sum(Sales)*100 , 2) As profit_Margin
From superstore
Group by year(`order Date`)
Order by Year;

------------------------------------------------------------------------------------------------------
#Impact Of Discount on profitablity 
--------------------------------------------------------------------------------------------------------

Select
Round(Discount , 1) as Discount_Level,
Round(sum(Profit)) as profit
From superstore
Group by Discount_Level
Order by Discount_Level;

---------------------------------------------------------------------------------------------------
#Products Profit Contribution
---------------------------------------------------------------------------------------------------
Select
`Product Name`,
Round(ABS(Sum(profit)), 0) As Total_Profit
From superstore
Group by `Product Name`
Having Sum(profit) < 0
Order by Total_profit desc
limit 10;

----------------------------------------------------------------------------------------------------
#profit margin by Segment
-----------------------------------------------------------------------------------------------------
Select
Segment,
Round(Sum(Profit)/Sum(Sales)*100,2) As profit_Margin
From superstore
Group by Segment;

---------------------------------------------------------------------------------------------------
#Top 10 Products by Profit Distribution 
----------------------------------------------------------------------------------------------------
Select
`Product Name`,
Round(ABS(Sum(profit)),2) As Total_Profit
From superstore
Group by `Product Name`
Having Sum(profit) < 0
Order by Total_profit ASC
limit 10;

-------------------------------------------------------------------------------------------------
#Worst Performing Products 
-------------------------------------------------------------------------------------------------
Select
`Product Name`,
Round((Sum(profit)),2) As Total_Profit
From superstore
Group by `Product Name`
Having Sum(profit) > 0
Order by Total_profit desc
limit 10;

--------------------------------------------------------------------------------------------------------------
#KPI Insights
---------------------------------------------------------------------------------------------------------------
SELECT
SUM(Sales) AS Total_sales
From superstore;
   
Select
sum(Quantity) As Total_stock
FROM superstore;
   
Select
COUNT(distinct `ORDER ID`) AS Total_orders
FROM superstore;

Select
Round(Sum(Case
   When Profit > 0 Then Profit
   Else 0
   End)) AS Total_Profit
   From superstore;
   
SELECT
Round(ABS(sum(Case
      When profit < 0 Then Profit
      Else  0 
      End)) ,0) as Total_loss
   FROM superstore;



