-- SELECT *, CAST(PaymentDate as datetime) as paymenttime
-- from payments; 

-- SELECT *, substring(country, 1,2) as code 
-- from customers;

Select customerName, concat(city,' ',country) as city_country
from customers
