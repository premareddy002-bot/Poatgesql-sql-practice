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