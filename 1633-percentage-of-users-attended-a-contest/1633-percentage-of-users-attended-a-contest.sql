select r.contest_id ,(count(distinct r.user_id)/ (select count(distinct user_id) from Users))*100 as "percentage"
from Register r
left join Users u
on r.user_id=u.user_id
group by r.contest_id
order by percentage desc , r.contest_id asc