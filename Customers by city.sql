select *
from customers
where upper(city) in 
('NYC' , 'London', 'Mumbai');
