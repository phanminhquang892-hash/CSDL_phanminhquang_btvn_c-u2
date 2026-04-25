use minimart;

-- lấy danh sách sản phẩm thuộc danh mục nuoc giai khat có giá từ 10000 đến 50000 và còn hàng
select *
from products
where category = 'nuoc giai khat'
and price between 10000 and 50000
and stock > 0;

-- tìm khách hàng họ nguyen hoặc ở ha noi
select *
from customers
where full_name like 'nguyen%'
or address like 'ha noi';

-- danh sách đơn hàng
select o.id, o.order_date, o.status, c.full_name
from orders o
join customers c on o.customer_id = c.id
order by o.order_date desc;

-- chi tiết hóa đơnn
select c.full_name, o.order_date, p.product_name, od.quantity, p.price
from order_details od
join orders o on od.order_id = o.id
join customers c on o.customer_id = c.id
join products p on od.product_id = p.id;

-- khách chưa từng mua hàng
select *
from customers
where id not in (
	select distinct customer_id from orders
);
