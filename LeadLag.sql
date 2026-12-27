-- select customernumber, paymentDate, amount,
-- lead(amount) over (partition by customerNumber order by paymentDate) as next_Payment

-- from classicmodels.payments


