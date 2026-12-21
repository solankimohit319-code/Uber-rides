-- Customer Experience Improvement 

-- Average VTAT AND CTAT by Vehicle type 
SELECT
  vehicle_type,
  ROUND(AVG(avg_vtat), 2) AS avg_vtat_rounded,
  ROUND(AVG(avg_ctat), 2) AS avg_ctat_rounded
FROM uber_rides
GROUP BY vehicle_type;

-- Customer Rating by vehicle type 

SELECT
  Vehicle_type,
  ROUND(AVG(customer_rating), 2) AS Customer_rating
FROM uber_rides
GROUP BY Vehicle_type;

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

-- Revenue & Vehicle Profitability 

-- Revenue By Vehicle type
SELECT vehicle_type, sum(booking_value) as Total_Revenue from uber_rides
group by Vehicle_type order by sum(booking_value) desc

-- Avg Booking Value by Vehicle Type
SELECT vehicle_type, round(avg(booking_value),2) as Total_Revenue from uber_rides
group by Vehicle_type order by round(avg(booking_value),2) desc

-- Ride cancellations and reductions

-- Customers vs driver Cancellations Rate
select sum(cancelled_by_customer) as cancelled_by_customer ,
sum(cancelled_by_driver) as cancelled_by_driver from uber_rides;

-- Top cancellations reasons
-- customers
select cancel_reason_by_customer , count(*) as Total_Cancellations   from uber_rides
group by cancel_reason_by_customer order by count(*) desc limit 5 offset 1;

-- Drivers
select driver_cancellation_reason , count(*) as Total_Cancellations   from uber_rides
group by driver_cancellation_reason order by count(*) desc limit 5 offset 1;

-- Cancellations rate by vehicle type
SELECT vehicle_type, sum(cancelled_by_customer) , sum(cancelled_by_driver) from uber_rides
group by Vehicle_type 

-- location and root optimization 
-- top pickup locations by booking 

select pickup_location, count(*) 
from uber_rides group by pickup_location order by Count(*) Desc limit 5

-- top drop locations by booking
select drop_location, count(*) 
from uber_rides group by drop_location order by Count(*) Desc limit 5 

-- Most popular pickup and drop location 
	select pickup_location, drop_location, count(*) As Total_booking
	from uber_rides where booking_status = "Completed" group by pickup_location, drop_location order by Count(*) Desc limit 5

-- Cancellation rate by pickup location

with cancellation_table as 
 (select * from uber_rides where
 booking_status = "cancelled_by_driver" or "cancelled_by_customer")
 select pickup_location, count(*) from cancellation_table group by pickup_location;


SELECT
    pickup_location,
    COUNT(*) AS total_bookings,
    SUM(CASE
        WHEN booking_status IN ('Cancelled by Driver', 'Cancelled by Customer')
        THEN 1 ELSE 0
    END) AS cancelled_bookings,
    ROUND(
        SUM(CASE
            WHEN booking_status IN ('Cancelled by Driver', 'Cancelled by Customer')
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate_pct
FROM uber_rides
GROUP BY pickup_location
ORDER BY cancellation_rate_pct DESC, cancelled_bookings DESC
LIMIT 5;








