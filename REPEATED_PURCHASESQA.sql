-- 1 how many -- unique customers and orders
 -- are there?
 
SELECT
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT order_id) AS unique_orders
FROM repeated_purchases;

-- 2 how many purhcases did each customer
-- make?

select Customer_ID , count(distinct order_id) as Purchases
from repeated_purchases
group by Customer_ID ;

-- 3 who are the repeat customers? --

SELECT
    customer_id
FROM repeated_purchases
GROUP BY customer_id
HAVING COUNT(DISTINCT order_id) > 1;


--  4 What Percentage of customers return ?

with returned_percentage as (
select customer_id , count(distinct order_id) as order_count
from repeated_purchases group by customer_id)

 select 
count(*) as total_customers ,
 sum(case when order_count > 1 then 1 else 0 end)
as returning_customers , 

round(sum(case when order_count > 1 then 1  else 0 end)
* 100.0 / count(*) ,2) as returning_customer_pct
from returned_percentage;
 

-- 5 how much revenue does each customer
    -- generate?
    
 select r.Customer_ID 
 , c.customer_name , 
 sum(quantity * unit_price)   
     as Total_Revenue 
  
  from repeated_purchases as r

 join customers as c

 on c.customer_id = r.Customer_ID
 group by r.Customer_ID , c.customer_name;
 
 -- 6 What percentage of revenue comes
  -- from returning customers?
  
  with revenue_percentages as ( 
  select customer_id
  from repeated_purchases
  group by customer_id 
  having count(distinct order_id ) > 1) ,
   
  revenue_by_customer as (
  select customer_id , 
  sum(quantity * Unit_Price)
       as total_Revenue 
  from repeated_purchases group by
  Customer_ID)
  
 select 
      ROUND(
    SUM(rbc.total_revenue) * 100.0 /
    (
    
    SELECT SUM(Quantity * Unit_Price)
     FROM repeated_purchases),
    2
) AS returning_revenue_percentage
  from revenue_percentages as rc 
  join revenue_by_customer as rbc
  on rc.customer_id = rbc.customer_id ;
  
  -- 7 which products generate the most
    -- revenue?
    select product ,round(sum(quantity * unit_price),2) as Total_revenue
    from repeated_purchases 
    group by product 
    order by total_revenue desc ;
    
 -- 8 which city has the highest revenue?
 
 select C.city , round(sum(quantity * unit_price),2) as highest_Revenue
 from repeated_purchases as r
 join customers as c
 on c.customer_id = r.Customer_ID
 group by C.city
 order by highest_Revenue desc
  ;
 
 --  9	What was each customer's first purchase?
 with customer_orders as (
 SELECT DISTINCT
        Customer_ID,
        Order_ID,
        Order_Date
    FROM repeated_purchases
),
 
 ranked_purchases as ( select 
 customer_id , order_date , order_id ,
 row_number () over(partition by customer_id order by order_date asc , order_id asc)
 as rn from 
 customer_orders) 
 
 select Customer_ID 
 ,order_id ,
 Order_Date from ranked_purchases 
 where rn = 1 ;
 
--  10	How many days pass between consecutive purchases?

with purchase_history as (
 select 
   distinct customer_id ,
   Order_Date , order_id ,
   lag(order_date) over (
   partition by customer_id
   order by order_date) as previous_order_date
 from repeated_purchases
)

select 
c.customer_id ,
 c.customer_name
, ph.order_date ,
ph.Order_Date ,
ph.order_id ,
ph.previous_order_date
,
DATEDIFF(
        DAY,
        previous_order_date,
        Order_Date 
    ) AS days_between

FROM purchase_history AS ph

JOIN customers AS c
    ON c.customer_id = ph.Customer_ID

WHERE ph.previous_order_date IS NOT NULL

ORDER BY
    ph.Customer_ID,
    ph.Order_Date,
    ph.order_id ;
--   11   Rank customers by total spending.

select customer_id , round(sum(quantity * unit_price), 2) as total_spending ,
dense_rank () over( order by sum(quantity * unit_price )desc) as customer_rank
from repeated_purchases group by Customer_ID  ;

--  12	Calculate cumulative spending for each customer.
with order_spending as (
select
  customer_id ,
  Order_ID , 
  Order_Date , 
  round(sum(quantity * unit_price), 2) 
            as Spending 
from repeated_purchases

 group by customer_id , order_id , order_date)

SELECT
    Customer_ID,
    Order_ID,
    Order_Date,
    Spending,

    ROUND(
        SUM(Spending) OVER (
            PARTITION BY Customer_ID
            ORDER BY Order_Date, Order_ID
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS Cumulative_Spending

FROM order_spending

ORDER BY
    Customer_ID,
    Order_Date,
    Order_ID;
 
 
 
  





