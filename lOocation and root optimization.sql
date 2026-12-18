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
order by cancellation_rate_pct desc limit 5
-- ORDER BY cancelled_bookings DESC, cancellation_rate_pct DESC limit 5;









