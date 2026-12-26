select 'customer' as type,
contactFirstName, contactLastName
from customers

union

select 'employee' as type,
 firstName, lastName
from employees;

select contactFirstName, contactLastName, country
from customers

union 

select firstName, lastName, country
from employees;