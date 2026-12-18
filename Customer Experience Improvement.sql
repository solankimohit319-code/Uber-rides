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