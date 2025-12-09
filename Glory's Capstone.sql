SELECT * FROM blissful.products;
select products.category, sum(orders.amount-(orders.quantity*products.unitPrice))
as Profit from orders 
join products on orders.productID = products.productID
group by products.category
order by Profit desc
limit 3;