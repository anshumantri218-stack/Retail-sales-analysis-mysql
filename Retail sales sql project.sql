
use test02;
show tables;
-- View the data
select * from retail;
-- 2. Data cleaning
-- check records containing null values
select * from retail
where ï»¿transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or price_per_unit is null
or quantiy is null
or cogs is null
or total_sale is null;

-- Deleting null value records
delete from retail
where ï»¿transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or price_per_unit is null
or quantiy is null
or cogs is null
or total_sale is null;

select * from retail;
-- Replace M with Male and F with Female
select distinct gender from retail;
set SQL_SAFE_UPDATES=0;
update retail
set gender='Male'
where gender='M';
update retail
set gender='Female'
where gender='F';
-- Verify cleaned Data
select * from retail;
-- 3.Data anlysis and Business Questions
-- Q1. Retrive all columns for sales made on November,5

select * from retail
where sale_date='05-11-2022';

-- Q2. Retrieve all transactions where the category is
-- clothing,quantity sold is greater than 2,
-- and the transaction occured in November,2022
select * from retail
where category='clothimg'
and quantiy>2
and sale_date>= '01-11-2022' 
and sale_date<'30-11-2022'
order by quantiy;
-- Q3. Calculate total sales revenue and the total number of transactions for each product category

select distinct category from retail;
select category,sum(total_sale) net_sales,count(ï»¿transactions_id) total_orders
from retail
group by category;

-- Q4. Find the average age of customers who purchased products from the Beauty category
select round(avg(age),2) avg_customer_age
from retail
where category='Beauty';

-- Q5. Retrieve all transactions where total_sale is greater than 1000.
select * from retail
where total_sale>1000
order by total_sale desc;

-- Q6. Calculate the total number of transactions made by each gender in each product category
select category,gender,count(ï»¿transactions_id) Total_transactions
from retail
group by category,gender;

-- Q7. Calculate the total monthly sales for each year and identify the best selling month in each year
with monthly_sales as(
select year(sale_date) as year,
month(sale_date) as month,
sum(total_sale) as total_sales,
rank() over(partition by year(sale_date)order by sum(total_sale)desc) as rnk
from retail
group by year(sale_date),month(sale_date))
select * from monthly_sales;

-- Q8. Identify the top 5 customers based on their highest total sales
select customer_id,sum(total_sale) sales_amount
from retail
group by customer_id
order by sales_amount desc
limit 5;

-- Q9. Calculate the number of unique customers who purchased products from each category
select category,count(distinct customer_id)as unique_customers
from retail
group by category
order by unique_customers;

-- Q10. Categorize transactions into morning,afternoon and evening shifts and coun the orders in each shifts
-- Morning: before 12.00 p.m.
-- Afternoon:12.00 to before 6.00 p.m
-- evening: 6.00 p.m onwards
select * from retail;
select 
case when sale_time<'12:00:00' then 'Morning'
	 when sale_time<'18:00:00' then 'afternoon'
     else 'Evening'
     end as shifts,count(*) total_orders
     from retail
     group by shifts;


