create database pizza;
use pizza;
create table data(
pizza_id int ,
order_id int,
pizza_name_id varchar(20),
quantity int,
order_date varchar(20),
order_time time,
unit_price float,
total_price float,
pizza_size varchar(50),
pizza_category varchar(20),
pizza_ingredients varchar(200),
pizza_name varchar(100)
);

#revenue
select round(sum(total_price),2) as revenue from data;

#average
select round(sum(total_price)/count(pizza_id),2) from data;

#sum of pizzas
select sum(quantity) from data;

#sum of orders
select count(distinct(order_id)) from data;

#avg pizzzas per order
select sum(quantity)/count(distinct(order_id)) from data;

update data 
set order_date = STR_TO_DATE(order_date,'%d-%m-%Y');

#trend by date
select dayname(order_date) , count(distinct(order_id)) from data
group by dayname(order_date);

#trend by month
select monthname(order_date) , count(distinct(order_id)) from data
group by monthname(order_date);

#percentage by category
select pizza_category , sum(total_price) *100 / ( select sum(total_price) from data) as p
from data 
group by pizza_category;

#percentage by size
select pizza_size , sum(total_price) *100 / ( select sum(total_price) from data) as p
from data 
group by pizza_size
order by p desc;

#top five by revenue
select pizza_name , round(sum(total_price),2) as revenue from data
group by pizza_name
order by revenue desc
limit 5 ;


#top five by quantity
select pizza_name , sum(quantity) as q from data
group by pizza_name
order by q desc
limit 5 ;

 #Top 5 by Total Orders
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM data
GROUP BY pizza_name
ORDER BY Total_Orders DESC
limit 5;

