select * from products;
-- * is use for all it shows all the columns and rows from the product and all 
select 
  product_id,
  product_name AS p_name , 
  stock_quantity AS "Stock_quantity"

from products;

select * from customers;

select DISTINCT country from customers;

select * 
from products
where price>200;


-- give meee products having stock qty > 0 and price <150

select * 
from products
where stock_quantity > 0 
and price < 150;

-- give meee products having stock qty > 0 or price <150

select * 
from products
where stock_quantity > 0 
or price < 150;

-- give meee products having stock qty = 0 or price <150

select * 
from products
where stock_quantity = 0 
or price < 150;

-- give mee products which are not active

select *
from products
where not is_active;

-- give me product having  price >120 and price <200

select *
from products
where price > 120 
and price <200;

select *
from products
where price between 120 and 200;

select *
from products
where price between 145 and 300;

select * from categories;

-- give me product from electronics as well as books

select * from products
where category_id = 1 or category_id = 3 or category_id = 4;

-- give me product from electronics as well as books and clothes and gym products

select * from products
where category_id IN (1,3,4,5);


INSERT INTO products
(product_name, price, stock_quantity, category_id)
VALUES
('Wireless keyboard', 100, 20, 1),
('Wireless buds', 700, 26, 1),
('Wireless headphones', 1000, 10, 1);

SELECT * FROM products;

-- give me products having product name 
-- stating with "wireless"

select * from products
where product_name LIKE 'Wireless%';

select * from products
where product_name LIKE '%less%';

-- give me customers who does not have phone numbers

select *from customers
where phone is null

-- give me customers who have phone numbers

select *from customers
where phone is not null


-- u have to change values of phone and city which have null values to unavailabe
select 
 first_name,
 last_name,
 coalesce(phone,'Phone number unavailable') as phone_num,
  coalesce(city,'No city') as city_name
from customers;

-- give mee products from cheaper to experience order
 select * from products
order by price asc ; 
-- ASC: ascending and DESC: descending

-- give mee products from expensive to cheaper order

select * from products
order by price desc ; 


-- give mee products from cheaper to expensive order for each categories

select * from products
order by category_id,price;

select * from products
order by category_id,price desc;

select * from products
order by category_id desc,price desc;

-- give mee most expensive producta 

select *from products
order by price desc
LIMIT 5;


-- pagination

select count(*) from products

select * from products
order by product_id
limit 5
OFFSET 10;

-- offset means those number of row u r skipping
-- example ---
FE: page: 1,2,3

p:1: OFFSET:0
p:2:OFFSET:10
p:3:offset:20


offset =(page - 1 ) * limit
-- ex
offset = (1-1) * 10 = 0
offset = (2 -1) * 10 =10