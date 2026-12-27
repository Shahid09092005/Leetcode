select d.name as "Department",temp.name as "Employee",temp.salary as "Salary"
from (select name,salary,departmentId,
DENSE_RANK() over (partition by departmentId order by salary desc) as"topSalary"
from Employee ) as temp
join Department as d
on temp.departmentId=d.id
where temp.topSalary<=3