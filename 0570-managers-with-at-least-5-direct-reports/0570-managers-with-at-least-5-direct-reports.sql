-- select *
-- from Employee e1
-- join Employee e2
-- on e1.id = e2.id
-- group by e2.managerId
-- group by
select name
from Employee 
where id in (select distinct managerId
from Employee 
group by managerId
having count(managerId)>4)