-- Ride booking performance analysis 

-- 1.0 completed vs cancelled vs incompleted Bookings
select booking_status, count(*) as Total_bookings 
from uber_rides group by booking_status;

-- 2.0 Booking performance by Vehocle type
select vehicle_type, count(*) as Total_bookings 
from uber_rides group by vehicle_type order by vehicle_type asc;

-- 3.0 Booking trend by month
select month(date) as Month_name , Count(*) as total_bookings 
from uber_rides group by month(date) order by Count(*) desc
limit 5;
-- 4.0 Booking trend by Time
select HOUR(Time) as Month_name , Count(*) as total_bookings 
from uber_rides group by HOUR(Time) order by Count(*) DESC LIMIT 5

