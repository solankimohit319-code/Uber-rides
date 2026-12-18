-- Revenue & Vehicle Profitability 

-- Revenue By Vehicle type
SELECT vehicle_type, sum(booking_value) as Total_Revenue from uber_rides
group by Vehicle_type order by sum(booking_value) desc

-- Avg Booking Value by Vehicle Type
SELECT vehicle_type, round(avg(booking_value),2) as Total_Revenue from uber_rides
group by Vehicle_type order by round(avg(booking_value),2) desc

