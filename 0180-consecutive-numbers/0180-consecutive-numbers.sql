select distinct l1.num as "ConsecutiveNums"
from Logs l1
join Logs l2
join logs l3
on l1.id=l2.id-1 and l2.id=l3.id-1 and l1.id+2=l3.id
where l1.num=l2.num and l2.num = l3.num and l3.num=l1.num