-- select *
-- from customers
-- where upper(city) in 
-- ('NYC' , 'London', 'Mumbai');

select * 
from orders T1
inner join customers t2
on t1.customernumber = t2.customernumber;


SELECT firstname, lastname, customername
from classicmodels.employees T1
left join classicmodels.customers T2
on T1.employeenumber = T2.salesrepemployeenumber;


SELECT A.customerName , B.amount, B.paymentDate
from classicmodels.customers A 
left join classicmodels.payments B
on A.customerNumber = B.customerNumber 
where B.customerNumber is null
;														-- inner join made payements
														-- left join both mde and did not make payment
														-- where is null no payment made 

-- ex

SELECT A.customerName , A.contactLastName, B.orderDate, B.status
from classicmodels.customers A
inner join classicmodels.orders B
on A.customerNumber = B.customerNumber;

SELECT A.contactFirstName , A.contactLastName, B.orderDate, B.orderNumber
from classicmodels.customers A
left join classicmodels.orders B
on A.customerNumber = B.customerNumber;


