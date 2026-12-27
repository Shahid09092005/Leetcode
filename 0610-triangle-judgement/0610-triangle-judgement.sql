select x,y,z,
Case
when z+y>x and x+z>y and x+y>z then "Yes"
else "No"
end as "triangle" 
from Triangle