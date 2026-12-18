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