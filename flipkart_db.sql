create table products(

product_id serial primary key,
name varchar(50) not null,
sku_code char(8) unique not null,
price numeric(10,2) default 0 check (price>=0),
stock_quantity int default 0 check(stock_quantity>=0),
is_available boolean default TRUE,
category text not null,
added_on date default current_date,
last_update timestamp default now()

);
insert into products(name,sku_code,price,stock_quantity,is_available,category) values
('Wireless Mouse','WM727475',799.78,60,TRUE,'Electronics'),
('Bluetooth Speaker','BS332345',1399.32,45,TRUE,'Electronics'),
('Laptop Stand','LP658744',499.3,38,TRUE,'Accessories'),
('USB-C Hub','UC346795',599.78,70,TRUE,'Stationary'),
('Notebook','NB345622',99.33,39,TRUE,'Stationary'),
('Pen Set','PS234567',199.43,10,TRUE,'Stationary'),
('Coffee Mug','CM234567',499.00,50,TRUE,'Home & Kitchen'),
('LED Desk Lamp','LED23456',899.00,20,TRUE,'Home & Kitchen'),
('Yoga Met','TM123456',199.56,10,TRUE,'Fitness'),
('Water Bottle','WB123456',699.00,90,TRUE,'Fitness');

select*from products;

select name price from products;

select*from products where category = 'Electronics';

select category from products group by category;

select category, count(*) from products
group by category
having count(*)>1;

select*from products order by price Asc;

select*from products limit 3;

select name as item_name , price as item_price from products;

select distinct category from products;

select count(product_id) from products;
select sum(price) from products;

select round(avg(price),2) from products;
select min(price) from products;
select max(price) from products;

select name,price from products
where price = (select min(price) from prodcuts);

select avg(price) from products
where category in ('Home & Kitchen','Fitness');

select name, stock_quantity from products
where is_available = TRUE
and stock_quantity>50 and price!=299.00;

select catergory, max(price) from products
group by category;

select distinct upper(category) from products
order by upper(category) desc;

select length(name) from products;

select name, substr(sku_code,1,2) from products;
select left(sku_code,2) from products;

select cancat_ws('',name, category) from products;
select replace(sku_code,left(sku_code,2),'GG') from products;

alter table products
add column price_tag text;

update products
set price_tag =
case
when price>100 then 'Expensive'
when price between 500 and 1000 then 'Moderate'
else 'Cheap'
end;

alter table products
add column availability_status varchar(40);

update products
set availability_status =
case
when is_available then 'In Stock'
else 'Out of Stock'
end;


alter table products
add column stock_level varchar(60);

update products
set stock_level =
case 
when stock_quantity>100 then 'High Stock'
when stock_quantity between 30 and 100 then 'Medium Stock'
else 'Low Stock'
end;

select*from products
