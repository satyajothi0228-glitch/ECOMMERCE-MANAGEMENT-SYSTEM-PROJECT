create database project;

use project;

select * from customers;
describe customers;
alter table customers modify last_login date;
alter table customers modify account_created date;

select * from orders;
alter table orders modify order_date date;
describe orders;
select * from payments;
select * from products;
select * from shipping;

select * from customers;


-- PEOJECT TASK 1

update customers
set loyalty_points =
case
when age<25 then loyalty_points +10
when age between 25 and 40 
then loyalty_points +20
else loyalty_points +5
end; 

-- PROJECT TASK 2

select c.country,
sum(o.order_value) as total_sales,
case when sum(o.order_value)>100000 then 'High'
when sum(o.order_value) between 50000 and 100000 then 'Medium'
else 'Low' 
end as sales_category
from customers c join orders o on c.customer_id=o.customer_id
group by c.country;

select * from orders;



-- PROJECT 3

select * from orders;

select
sum(case when payment_method='Credit Card' then quantity end) credit_card_qty,
sum(case when payment_method='PayPal' then quantity end) pay_pal_qty,
sum(case when payment_method='Cash' then quantity end) cash_qty
from orders;


use project;

-- PROJECT 4
select * from orders;


select customer_id,customer_name,customer_order_value from 
(select c.customer_id,c.customer_name,round(sum(o.order_value)) as customer_order_value,
rank()over(order by sum(o.order_value) desc) from customers c 			
join orders o on c.customer_id = o.customer_id
group by c.customer_id,c.customer_name) as customer_rank
order by customer_order_value desc limit 3;


-- PROJECT 5

select  * from orders;

select product_id,sum(quantity) total_qty
from orders
group by product_id
having sum(quantity) > (select avg(quantity) from orders);




-- PROJECT 6

delimiter # #
create procedure order_det(in cid int)
begin
select * from orders where customer_id=cid;
end # #
delimiter ;

call order_det(101);

-- PROJECT TASK 7

select * from orders;
delimiter @ @
create procedure recent_updates(in prdt_cus_id int,
 inout total_spent decimal (10,2) 
)
begin
select sum(order_value) 
into total_spent 
from orders 
where customer_id= prdt_cus_id;
end @ @
delimiter ;

call recent_updates(4322,@total_spent);
select @total_spent;


-- PROJECT 8


delimiter # #
create trigger update_loy_pts
before insert  on customers
for each row
begin
if new.loyalty_points is null
then set new.loyalty_points = 0;
end if;
end # #
delimiter ;


-- PROJECT 9

delimiter //
create trigger after_order_insert
after insert on orders
for each row
begin
    update products
    set stock_quantity = stock_quantity - new.quantity
    where product_id = new.product_id;
end//
delimiter ;

delimiter \\
create trigger after_insert_prdt
after insert on orders
for each row
begin
update products
set stock_quantity = stock_quantity - new.quantity
where product_id = new.product_id;
end//
delimiter ;

select * from products;
select * from orders;

insert into orders
values (1003,4555,1,'2024-05-02','delivered',5,0.02,18.69,'credit card',143.34);
 select @total_spent;

