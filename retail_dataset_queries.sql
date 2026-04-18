---- View the dataset----
select*
from retail_dataset;

---- Count total numbers of orders ----
select count(*) as total_orders
from retail_dataset;

---- Find total sales -----
select sum(sales) as total_sales
from retail_dataset;

---- Find average sales ----
select avg(sales) as avg_sales
from retail_dataset;

---- List all unique regions ----
select distinct region
from retail_dataset;

---- Total sales  by region ----
select region, sum(sales) As total_sales
from retail_dataset
group by region;

---- Total sales by state ----
select state, sum(sales) As total_sales
from retail_dataset
group by state
order by total_sales desc;

---- Monthly sales trend ----
select MONTH,
    sum(sales) as total_sales
    from retail_dataset
    group by MONTH;
    
---- Most used shipping mode ----
select shipping_mode, count(*) as usage_count
from retail_dataset
group by shipping_mode
order by usage_count desc;

---- Average delivery time per shipping mode
select shipping_mode, avg(delivery_days)as avg_days
from retail_dataset
group by shipping_mode;

---- Top 10 customers by total spending ----
select customer_id, sum(sales) as total_spent
from retail_dataset
group by customer_id
order by total_spent desc
limit 10;

---- Rank customers spending ----
select 	
customer_id,
sum(sales) as total_spent,
rank() over (order by sum(sales) desc) as ranking
from retail_dataset
group by customer_id;
    
---- Identifty delayed shipments ----
select *,
	case
    when delivery_days > 5 then "Delayed"
    else "On Time"
    end as delivery_status
    from retail_dataset;
    
    ---- Count delayed vs on time shipments ----
select
 case
	when delivery_days > 5 then "Delayed"
    else "On Time"
    end as delivery_status,
    count(*) as total
    from retail_dataset
    group by delivery_status;
    
    ---- Best performing category ----
    select category, sum(sales) as total_sales
    from retail_dataset
    group by category
    order by total_sales desc;
    
    ---- which month had the highest sales? ----
    select month,
    sum(sales) as total_sales
    from retail_dataset
    group by month
    order by total_sales desc
    limit 1;
    
  