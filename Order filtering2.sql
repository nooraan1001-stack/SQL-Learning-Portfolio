-- select customernumber, paymentDate, amount,
-- lead(amount) over (partition by customerNumber order by paymentDate) as next_Payment

-- from classicmodels.payments

-- Display the orderDate, ordernumber, salerepemployeenumer for each sales reps second order

with main_cte as
(
select orderdate, t1.orderNumber, salesRepEmployeeNumber,
row_number() over (partition by salesRepEmployeeNumber order by orderDate) as ReporderNumber

from orders t1 
inner join customers t2
on t1.customernumber = t2.customerNumber
join employees t3
on t2.salesRepEmployeeNumber = t3.employeeNumber
)

select * 
from main_cte
where repordernumber = 2;