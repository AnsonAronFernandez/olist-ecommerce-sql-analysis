use olist_store_analysis;
-- SELECT * FROM olist_store_analysis.olist_sellers_dataset;
-- Rename table olist_store_analysis.olist_sellers_dataset to Sellers_data;
-- select * from sellers_data;
-- select * from product_dataset;
-- select count(product_id) from product_dataset;
-- select * from reviews_dataset;
-- select count(review_id) from reviews_dataset;
select * from  customers_dataset;
alter table customers_dataset
drop column product_length_cm;
select * from customers_dataset;
select * from order_items_dataset;
select * from order_payment_dataset;		
select * from order_reviews_dataset;
select * from orders_dataset;
select * from product_category_name_translation;
select * from products_dataset;
select * from  sellers_dataset;




-- # 1 - KPI
-- #weekday and weekend (order_purchase_timestamp) Payment Statistics


select
    case when DAYOFWEEK(STR_TO_DATE(O.ORDER_PURCHASE_TIMESTAMP, '%Y-%m-%d')) IN (1,7) THEN 'WEEKEnd' ELSE 'WEEKDAY' END AS DAYTYPE,
    count(distinct o.order_id) as Totalorders,
    round(sum(p.payment_value)) as Totalpayments,
    round(avg(p.payment_value)) as Averagepayments
    from 
        orders_dataset o
	join
        order_payment_dataset p on o.order_id = p.order_id
	group by
         daytype;
 
 
 
--  2nd KPI
-- Number of orders with a review score of 5 and payment type as a credit card
 
    
select
    count(distinct p.order_id) as NumberofTotals
from
    order_payment_dataset p
join
    order_reviews_dataset r on
    p.order_id = r.order_id
where 
     r.review_score = 5
and p.payment_type = 'credit_card';




    
--  3rd KPI_shop
--  The average Number of days taken for order_delivered_customer_date for pet_shop

select * from orders_dataset;
select * from products_dataset;


select
	product_category_name,
    round(avg(datediff(order_delivered_customer_date,order_purchase_timestamp))) as avg_delivery_days
from
    orders_dataset o 
join 
	order_items_dataset i on
    o.order_id = i.order_id
join 
    products_dataset p on
    p.product_id = i.product_id
where
	p.product_category_name = "Pet_shop"
    and o.order_delivered_customer_date;
    
    
select * from Customers_dataset;
select * from products_dataset;


-- 4th KPI
-- Average price and payments values from customers of Sao Paulo City

select
	round(avg(i.price)) as Avg_price,
    round(avg(p.payment_value)) as avg_payment_value
from 
	customers_dataset c
join
	orders_dataset o on o.customer_id = c.customer_id
join
	order_items_dataset i on o.order_id = i.order_id
join
	order_payment_dataset p on o.order_id = p.order_id
where
    c.customer_city = "Sao Paulo";
  
  
 --  5th KPI
--   Relationship between shipping days(Order_delivered_customer_date - order_purchase_timestamp) vs review score
  
    
    select 
		round(avg(datediff(order_delivered_customer_date,order_purchase_timestamp))) as AvgShippingdays,Review_score
	from
		orders_dataset o
	join 
		order_reviews_dataset r on r.order_id = o.order_id
	where
		order_delivered_customer_date is not null
	and order_purchase_timestamp is not null
    group by
			review_score;
		


    
    

  


   
     
          
         

    









