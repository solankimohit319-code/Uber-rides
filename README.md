# Uber Rides Data Analysis & KPI Dashboard

## Project Overview
This project is an end-to-end data analysis of **150,000+ Uber ride bookings**, built using **MySQL** for data extraction and querying and **Microsoft Excel** for data cleaning, KPI tracking, and interactive dashboard visualization. 

The goal of this analysis is to uncover booking trends, revenue drivers, cancellation bottlenecks, vehicle category performance, and service quality metrics to support data-driven operational and business decisions.

---

## Dataset
* **File:** `Uber_rides.xlsx` (48.7 MB, ~150,000 rows)
* **Download:** Available in the [v1.0 Release Assets](https://github.com/solankimohit319-code/Uber-rides/releases/tag/v1.0)
* **Scope:** Ride-level booking records including date/time, booking status, vehicle type, pickup/drop locations, ride distance, booking value, payment method, VTAT/CTAT wait times, cancellation reasons, and customer/driver ratings.

---

## Repository Structure
| File | Description |
| :--- | :--- |
| `uber_ride_sql.sql` | Complete MySQL queries used to extract KPIs, aggregate metrics, and answer business questions. |
| `uber_rides_analysis.pdf` | Final exported PDF report summarizing the Excel analysis, charts, and visual dashboard. |
| `Uber_rides.xlsx` | Full raw & cleaned dataset (hosted in GitHub Releases due to file size). |
| `.gitattributes` | Git LFS configuration for tracking large files. |

---

## Business Objectives
1. **Maximize Revenue & Booking Value:** Identify top-performing vehicle types, routes, and time windows to optimize fare and revenue generation.
2. **Optimize Supply & Demand Matching:** Track hourly, daily, and monthly booking trends and geographic hotspots to align driver availability with peak demand.
3. **Reduce Ride Cancellations & Incomplete Trips:** Measure cancellation rates and identify the root causes behind customer- and driver-initiated cancellations.
4. **Enhance Customer Experience & Retention:** Monitor customer/driver ratings and evaluate average wait times (VTAT & CTAT).
5. **Streamline Vehicle Fleet & Payment Channels:** Compare performance across vehicle categories and analyze preferred payment methods.

---

## Business Questions Answered
1. **Booking Volume & Completion Trends:** What is the total number of ride bookings, and what percentage are successfully completed versus cancelled or incomplete?
2. **Revenue & Booking Value:** What is the total booking value generated, and what is the average fare per ride across different vehicle categories?
3. **Peak Demand Analysis:** Which hours of the day, days of the week, and months experience the highest and lowest ride demand?
4. **Vehicle Type Performance:** Which vehicle categories (e.g., Auto, Go Mini, Sedan, Bike, Premier) drive the most rides, highest revenue, and best completion rates?
5. **Cancellation Root Causes:** What are the primary reasons for customer-initiated and driver-initiated cancellations, and when do cancellations spike?
6. **Top Pickup & Drop Locations:** Which pickup and drop-off locations generate the highest trip volume and revenue?
7. **Ride Distance vs. Fare:** How does average ride distance vary by vehicle type, and which segments deliver the highest value per kilometer?
8. **Payment Method Preferences:** Which payment methods (UPI, Cash, Credit/Debit Card, Wallet) are used most frequently, and how do they correlate with booking value?
9. **Service Quality & Wait Times:** What are the average customer and driver ratings, as well as average VTAT (Vehicle Time to Arrival) and CTAT (Customer Time to Arrival) across vehicle types?

---

## Tools & Technologies Used
* **MySQL:** Data extraction, filtering, grouping, aggregations, and solving business queries (`uber_ride_sql.sql`).
* **Microsoft Excel:** Data cleaning, Pivot Tables, dynamic formulas (`SUM`, `AVERAGE`, `IF`, `XLOOKUP`, `GETPIVOTDATA`), and interactive KPI dashboard creation.
* **Git & GitHub:** Version control and repository hosting using Git LFS for large datasets.

---

## Methodology
1. **Data Collection & Inspection:** Imported the 150,000-row dataset and audited columns, data types, missing values, and duplicates.
2. **SQL Analysis (`MySQL`):** Wrote structured queries to calculate booking status breakdowns, revenue metrics, cancellation reasons, location rankings, and rating/wait-time averages.
3. **Excel Dashboard & Visualization:** Built Pivot Tables and charts summarizing KPIs across time, vehicle type, payment method, and cancellation status, exported as `uber_rides_analysis.pdf`.
4. **Recommendations:** Synthesized operational insights to reduce cancellations, improve fleet allocation during peak hours, and enhance customer satisfaction.

---

## How to Use This Repository
1. Download `Uber_rides.xlsx` from the [v1.0 Release Assets](https://github.com/solankimohit319-code/Uber-rides/releases/tag/v1.0).
2. Import the dataset into your **MySQL** database and run the queries in [uber_ride_sql.sql](https://github.com/solankimohit319-code/Uber-rides/blob/main/uber_ride_sql.sql) to reproduce the analysis.
3. Open [uber_rides_analysis.pdf](https://github.com/solankimohit319-code/Uber-rides/blob/main/uber_rides_analysis.pdf) to view the visual summary and dashboard insights.

---

## Author
**Mohit Solanki**  
* GitHub: [@solankimohit319-code](https://github.com/solankimohit319-code)
## Dataset
The full dataset (`Uber_rides.xlsx`, 48.7 MB) is available to download in the [v1.0 Release Assets](https://github.com/solankimohit319-code/Uber-rides/releases/tag/v1.0).
