select customername, count(orderNumber) as orders
from orders as t1
inner join customers as t2
on t1.customerNumber = t2.customerNumber
group by customername
order by orders desc;

select customername, min(orderDate) as first_orderDate, max(orderDate) as Last_orderDate
from orders as t1
inner join customers as t2
on t1.customerNumber = t2.customerNumber
group by customername;