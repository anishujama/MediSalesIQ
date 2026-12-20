use tata1mg_db;
#Total Orders, Delivered orders, reveneue, average order value of oct 2026

select  * from orders;
select count(order_id) as Total_orders,
count(order_id) as Delivered_orders,
sum(order_value) as reveneue,
round(sum(order_value)/count(order_id),2) as AOV
from orders
where order_status = 'Delivered' and
year(order_datetime) = 2026
and month(order_datetime) = 10;

-- top 10 cities by total orders, % share of these cities to total orders
select cities.city_name,
count(orders.order_id) as total_order,
concat(round((count(orders.order_id) / 
(select count(order_id) from orders)*100),2),"%") as percent_share
from cities join customers
on cities.city_id = customers.city_id
join orders
on customers.customer_id = orders.customer_id
group by cities.city_name
order by total_order desc limit 10;

select * from orders;

-- for each express city,find the percent of express orders delivers after 60 min 
with cte1 as (select cities.city_name,
concat(timestampdiff(minute, orders.order_datetime,orders.delivered_datetime),' min') as time_taken
from cities join customers using(city_id)
join orders using(customer_id)
where delivery_type = 'Express')

select city_name,sum(time_taken > 60) as lateorder, count(time_taken) as expressorder, concat(round((sum(time_taken > 60)/count(time_taken))*100,2),'%') as minutepercent from cte1
group by city_name
order by minutepercent;

select * from cities;
select * from orders;
select * from customers;
select * from products;
select * from order_items;
-- compare fever and cold sales sep oct 2025 with sem-oct 2026 , yoy growth
with cte1 as (select cities.region, orders.order_datetime, order_items.quantity*order_items.unit_price as sales
from cities join customers using (city_id) join orders using(customer_id)
join order_items using(order_id) join products using(product_id)
where products.category = "Fever & Cold" and order_items.item_status = "Fulfilled" and orders.order_status = "Delivered"),

cte2025 as (select region , sum(sales) sales25 
from cte1 where order_datetime >= "2025-09-01" and order_datetime < "2025-10-31"
group by region),

cte2026 as (select region , sum(sales) sales26 from cte1 
where order_datetime >= "2026-09-01" and order_datetime < "2026-10-31"
group by region ) 

select cte2025.region,cte2025.sales25,cte2026.sales26, 
concat(round(((cte2026.sales26-cte2025.sales25)/cte2025.sales25)*100,2),'%') as yoy
from cte2025 join cte2026 using (region)
order by yoy asc













         