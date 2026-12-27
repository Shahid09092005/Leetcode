# extract first login
with first_time_login as (
    select player_id,min(event_date) as min_date
    from Activity
    group by player_id
)

select round(avg(if(a.event_date=date_add(f.min_date,INTERVAL 1 DAY),1,0)),2) as"fraction"
from first_time_login f
left join Activity a
on a.player_id = f.player_id and a.event_date=date_add(f.min_date,INTERVAL 1 DAY)