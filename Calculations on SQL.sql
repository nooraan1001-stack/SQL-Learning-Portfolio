select paymentDate, sum(amount) as total_payments
from payments
group by paymentDate
having total_payments > 50000
order by paymentDate;

select paymentdate, max(amount) as highest, min(amount) as lowest
from payments
group by paymentDate;