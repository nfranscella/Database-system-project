-- 1 
select distinct p.property_id
from property p
join location l on p.location_id = l.location_id
join reservation r on p.property_id = r.property_id
where l.state_province = 'NY'
  and year(r.start_date) = 2024
order by p.property_id asc;


-- 2
select distinct g.guest_id
from guestaccount g
join (
  select guest_id, min(start_date) as first_order_date
  from reservation
  group by guest_id
) first_orders on g.guest_id = first_orders.guest_id
where first_orders.first_order_date > '2024-03-01'
order by g.guest_id desc;

-- 3

select h.username as hostname, count(*) as complaint_count
from hostaccount h
join cancellations c on h.host_id = c.host_id
where c.date_cancellation >= date_sub(current_date, interval 6 month)
group by h.host_id
having complaint_count > 3
order by complaint_count desc;

-- 4

select 
  p.title as property_name,
  sum(r.total_price) as total_revenue
from property p
join location l on p.location_id = l.location_id
join reservation r on p.property_id = r.property_id
where l.state_province = 'CA'
  and r.start_date between '2024-06-01' and '2024-08-31'
group by p.property_id
order by total_revenue desc;

-- 5

select 
  p.title as property_name,
  r.total_price as original_price,
  round(r.total_price * 0.9, 2) as discounted_price
from reservation r
join property p on r.property_id = p.property_id
join location l on p.location_id = l.location_id
where l.state_province = 'HI'
  and r.start_date >= date_sub(current_date, interval 3 month)
order by p.title asc;


-- 6
select 
  g.first_name, 
  g.last_name,
  count(r.reservation_id) as total_bookings
from guestaccount g
join reservation r on g.guest_id = r.guest_id
join property p on r.property_id = p.property_id
join location l on p.location_id = l.location_id
where l.city = 'Chicago'
  and year(r.start_date) = 2024
group by g.guest_id
having total_bookings > 2
order by total_bookings asc;




-- 7 
select p.property_id
from property p
where not exists (
  select 1 
  from reservation r 
  where r.property_id = p.property_id 
    and r.start_date > '2023-11-01'
)
order by p.property_id asc;


-- 8
select 
  pt.type_name as product_type,
  count(r.reservation_id) as total_quantity,
  sum(r.total_price) as total_revenue
from propertytype pt
join property p on pt.property_type_id = p.property_type_id
join reservation r on p.property_id = r.property_id
where year(r.start_date) = 2023
group by pt.type_name
order by pt.type_name asc;



-- 9
select 
  l.city,
  count(distinct g.guest_id) as number_of_customers
from guestaccount g
join reservation r on g.guest_id = r.guest_id
join property p on r.property_id = p.property_id
join location l on p.location_id = l.location_id
where l.state_province = 'FL'
  and r.start_date >= date_sub(current_date, interval 1 year)
group by l.city
having count(r.reservation_id) >= 4
order by number_of_customers desc;



-- 10
select distinct g.guest_id
from guestaccount g
join reservation r on g.guest_id = r.guest_id
where r.start_date > '2022-12-08'
  and g.guest_id not in (
    select distinct guest_id
    from reservation
    where start_date between '2024-01-01' and '2024-12-31'
  )
order by g.guest_id asc;


