-- Task 2 Queries
-- Q1
SELECT Product_ID, Product_Name, SUM(Sales) as Total_Sales FROM sales_table GROUP BY Product_ID ORDER BY Total_Sales DESC LIMIT 5;
-- Q2
SELECT Order_Date, SUM(Sales) as Daily_Sales FROM sales_table GROUP BY Order_Date ORDER BY Order_Date LIMIT 5;
-- Q3
SELECT Customer_ID, Customer_Name, Total_Spend, CASE WHEN Total_Spend > 5000 THEN 'High Value' WHEN Total_Spend BETWEEN 2000 AND 5000 THEN 'Medium Value' ELSE 'Low Value' END as Customer_Segment FROM (SELECT Customer_ID, Customer_Name, SUM(Sales) as Total_Spend FROM sales_table GROUP BY Customer_ID) LIMIT 5;
-- Q4
SELECT Category, Product_Name, Total_Sales, RANK() OVER (PARTITION BY Category ORDER BY Total_Sales DESC) as Sales_Rank FROM (SELECT Category, Product_Name, SUM(Sales) as Total_Sales FROM sales_table GROUP BY Category, Product_Name) LIMIT 5;
-- Q5
SELECT Customer_Name, Order_Date, Sales, ROW_NUMBER() OVER (PARTITION BY Customer_ID ORDER BY Order_Date DESC) as Transaction_Seq FROM sales_table LIMIT 5;
-- Q6
SELECT Order_Date, Sales, LAG(Sales, 1) OVER (ORDER BY Order_Date) as Previous_Sales FROM sales_table LIMIT 5;
-- Q7
SELECT Customer_Name, Order_Date, Sales, LEAD(Sales, 1) OVER (PARTITION BY Customer_ID ORDER BY Order_Date ASC) as Next_Order_Sales FROM sales_table LIMIT 5;
-- Q8
WITH Category_Count AS (SELECT Category, COUNT(DISTINCT Order_ID) as Total_Orders FROM sales_table GROUP BY Category) SELECT * FROM Category_Count ORDER BY Total_Orders DESC;
-- Q9
SELECT Category, Sub_Category, SUM(Sales) as Sub_Cat_Sales FROM sales_table GROUP BY Category, Sub_Category HAVING Sub_Cat_Sales > 5000 ORDER BY Sub_Cat_Sales DESC LIMIT 5;
-- Q10
SELECT Region, State, Total_State_Sales FROM (SELECT Region, State, SUM(Sales) as Total_State_Sales, RANK() OVER (PARTITION BY Region ORDER BY SUM(Sales) DESC) as Rank FROM sales_table GROUP BY Region, State) WHERE Rank = 1;