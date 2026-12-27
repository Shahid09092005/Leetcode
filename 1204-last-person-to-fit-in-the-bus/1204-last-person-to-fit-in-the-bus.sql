with ctc as (select person_id,person_name,weight,turn,
sum(weight) over(order by turn asc) as "runningSum"
from Queue )

select person_name
from ctc
where runningSum<=1000
order by runningSum desc
limit 1