-- W1
select
	m.membership	 	as membership_type,
	count(t.trip_id) 	as trip_count,
	round(sum(t.cost), 2) as total_cost
from 	trips			as t
JOIN members AS m ON t.member_id = m.member_id
group by m.membership
order by trip_count desc;

-- W2
select 
        m.first_name     as first_name,
        m.last_name      as last_name,
        count(t.trip_id) as trip_count
from 	trips 		 as t
JOIN members AS m ON t.member_id = m.member_id
group by m.member_id
having   trip_count > 10
order by trip_count desc, last_name asc;

-- W3
select
	t.trip_id 	as trip_id,
	m.last_name	as last_name,
	s.name		as start_station,
	t.duration_mins as duration_in_minutes
from	trips		as t
JOIN members AS m ON t.member_id = m.member_id
JOIN stations AS s ON s.station_id = t.start_station
where duration_in_minutes > 60
order by duration_in_minutes desc;

-- W4
select
        s.name           as station_id, 
        count(t.trip_id) as trip_count
from    trips            as t
JOIN stations AS s ON t.start_station = s.station_id
where t.start_time like '2026-11-%'
group by s.name 
having trip_count > 5
order by trip_count desc, s.name asc;

-- W5
select
	m.last_name 	     as last_name,
	round(sum(t.cost),2) as total_cost
from trips   as t
JOIN members AS m ON t.member_id = m.member_id
JOIN bikes   AS b ON t.bike_id	 = b.bike_id
where  b.bike_type = 'electric'
group  by m.member_id
having total_cost > 50
order  by total_cost desc;
