CREATE DATABASE MiniMart;
USE MiniMart;
create table customers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(15) unique,
    address varchar(255),
    customer_type enum('Normal', 'VIP') default 'Normal'
);

create table products (
    id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(50),
    price decimal(10,2) check (price >= 0),
    stock int check (stock >= 0)
);

create table orders (
    id int primary key auto_increment,
    customer_id int,
    order_date date,
    status enum('completed', 'cancelled') default 'completed',
    foreign key (customer_id) references customers(id)
);

create table order_details (
    id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int check (quantity > 0),
    total_price decimal(10,2),
    foreign key (order_id) references orders(id) on delete cascade,
    foreign key (product_id) references products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901', 'HN', 'VIP'),
('Tran Thi B', '0902', 'HCM', 'Normal'),
('Le Van C', '0903', 'DN', 'VIP'),
('Pham Thi D', '0904', 'HP', 'Normal'),
('Hoang Van E', '0905', 'HN', 'Normal'),
('Do Thi F', '0906', 'QN', 'Normal'), 
('Vu Van G', '0907', 'ND', 'Normal'); 

insert into products (product_name, category, price, stock) values
('Milk', 'Food', 20000, 50),
('Bread', 'Food', 10000, 100),
('Apple', 'Food', 15000, 0), -- hết hàng
('Shampoo', 'Personal Care', 80000, 30),
('Soap', 'Personal Care', 15000, 60),
('Toothpaste', 'Personal Care', 25000, 40),
('Notebook', 'Stationery', 20000, 70),
('Pen', 'Stationery', 5000, 200),
('Pencil', 'Stationery', 3000, 150),
('Eraser', 'Stationery', 2000, 90),
('Nước giải khát', 'Food', 2000, 90);

insert into orders (customer_id, order_date, status) values
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

insert into order_details (order_id, product_id, quantity, total_price) values
(1, 1, 2, 40000),
(1, 2, 1, 10000),
(1, 4, 1, 80000),

(2, 3, 2, 30000),
(2, 5, 3, 45000),

(3, 6, 1, 25000),
(3, 7, 2, 40000),

(4, 8, 5, 25000),
(4, 9, 3, 9000),

(5, 10, 4, 8000),
(5, 1, 1, 20000),
(5, 2, 2, 20000);


update products
set stock = stock - 5
where id = 1;

update products
set stock = stock - 5
where id = 1 and stock >= 5;

UPDATE products
SET price = 20000
WHERE product_name = 'Nước giải khát';

select *
from products
where category = 'Nước giải khát'
and price between 10000 and 50000
and stock > 0;

select *
from customers
where full_name like 'Nguyen%'
or address = 'HN';
-- danh sách đơn hàng
select o.id as order_id,
       o.order_date,
       o.status,
       c.full_name
from orders o
join customers c on o.customer_id = c.id
order by  o.order_date DESC;
-- In chi tiết hóa đơn

select c.full_name,
       o.order_date,
       p.product_name,
       od.quantity,
       p.price as unit_price
from orders o
join customers c on o.customer_id = c.id
join order_details od on o.id = od.order_id
join products p on od.product_id = p.id;

select *
from customers
where id not in (
    select distinct customer_id
    from orders
);

select SUM(od.total_price) as total_revenue
from orders o
join order_details od on o.id = od.order_id
where o.status = 'completed';

select 
    category as category_name,
    COUNT(*) as total_products,
    avg(price) as avg_price
from products
group by  category;

SELECT 
    c.full_name,
    SUM(od.total_price) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.id, c.full_name
HAVING SUM(od.total_price) > 500000;

SELECT *
FROM products
WHERE price > (
    SELECT AVG(price) FROM products
);

