-- 1. Name and price of the 5 most expensive products
select p.name, p.price from products p
order by p.price desc
limit 5;

-- 2. Customers from Sao Paulo
select c.first_name, c.last_name, c.email from customers c
where c.city = 'Sao Paulo';

-- 3. Products with stock below 20, lowest stock first
select p.name, p.stock from products p
where p.stock < 20
order by p.stock asc;

-- 4. How many orders are cancelled
select count(*) as cancelled_orders from orders o
where o.status = 'cancelled';

-- 5. Cost price and profit per unit, highest profit first
select p.name, p.cost_price, p.price - p.cost_price as profit from products p
order by profit desc;