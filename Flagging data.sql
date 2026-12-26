SELECT *,
case when comments like '%dispute%' then 1 else 0 end as disputed,
case when comments like '%negotiate%' then 'negotiated order'
when comments like '%dispute%' then 'disputed order'
else 'No dispute or Negotiated' end as status_1
from classicmodels.orders;