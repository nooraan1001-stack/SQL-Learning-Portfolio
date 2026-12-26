-- select 
-- case when creditLimit < 75000 then 'a: less than 75k'
-- when creditLimit between 75000 and 100000 then 'b: 75k-100k'
-- when creditLimit >150000 then 'd:over 150k'

-- else 'Other' end as credit_limit_grp,

-- count(distinct c.customernumber) as customers
-- from classicmodels.customers c
-- group by credit_limit_grp;





with main_cte as
(
select t1.ordernumber, orderdate, quantityordered, productname,productline,

case when quantityordered > 40 and productline = 'Motorcycles' then 1 else 0 end as ordered_over_40_motorcycles

from classicmodels.orders t1

join classicmodels.orderdetails t2 on t1.orderNumber = t2.orderNumber
join classicmodels.products t3 on t2.productcode= t3.productCode
)

select orderdate, sum(ordered_over_40_motorcycles) as ordered_over_40_motorcycles
from main_cte
group  by orderDate;













