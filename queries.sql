-- First Query: Inner Join 
select booking_id, u.name as customer_name, v.name as vehicle_name, start_date, end_date, b.status  
  from bookings as b 
  inner join users as u on b.user_id = u.user_id
  inner join vehicles as v on b.vehicle_id = v.vehicle_id;

-- 2nd Query: Not exists 
select * from vehicles as v where not exists 
  (select * from bookings as b where v.vehicle_id = b.vehicle_id);

-- 3rd Query: Where 
select * from vehicles as v where v.status = 'available' and v.type = 'car';

-- 4th Query: GROUP BY and HAVING 
select v.name as vehicle_name, count(*) as total_bookings from bookings as b 
  inner join vehicles as v on b.vehicle_id = v.vehicle_id 
  group by v.vehicle_id having count(*) > 2;