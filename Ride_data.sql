create database ola;
use ola;
select * from info;
select count(`Booking ID`) from info;

-- 1. Retrieve all successful bookings:
create view successful_bookings as select * from info where `Booking Status`="Success";
select * from successful_bookings;

-- 2. Find the average ride distance for each vehicle type:
select round(avg(`Ride Distance`),1) , `Vehicle Type` from info group by `Vehicle Type`;

-- 3. Get the total number of cancelled rides by customers:
select count(`Cancelled Rides by Customer`) from info where `Cancelled Rides by Customer`= 1;

-- 4. List the top 5 customers who booked the highest number of rides:
select `Customer ID`, count(*) as total from info group by `Customer ID` order by total desc limit 5;

-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
select count(*)as Total_Cancelled_Rides_by_Drivers from info where `Reason Driver Cancel`="Personal & Car related issues";

-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
select Max(`Driver Ratings`)as Max_Rating, min(`Driver Ratings`)as Min_Rating from info where `Vehicle Type`="Prime Sedan";

-- 7. Retrieve all rides where payment was made using UPI:

-- 8. Find the average customer rating per vehicle type:
select round(avg(`Customer Rating`),2)as average from info group by `Vehicle Type`;

-- 9. Calculate the total booking value of rides completed successfully:
select sum(`Booking Value`) from info where `Booking Status`="Success";

-- 10. List all incomplete rides along with the reason
select `Incomplete Rides`,`Incomplete Rides Reason` from info where `Incomplete Rides` = 1;

-- 11 Calculate the cancellation rate (%) for each vehicle type. 
select `Vehicle Type`, round(sum(`Booking Status`<>"Success")*100/count(`Booking Status`),2)as cancellation_rate from info group by `Vehicle Type`;

-- 12 Find the top 3 vehicle types generating the highest revenue.
select `Vehicle Type`,sum( `Booking Value`)as Revenue from info group by `Vehicle Type` order by REvenue desc limit 3;

-- 1️3 Find the monthly revenue trend for each vehicle type. (Group by Year, Month, Vehicle Type)
select `Vehicle Type`,Month,sum(`Booking Value`)as Revenue from info group by Month,`Vehicle Type`;

-- 14 Calculate average ride distance for successful rides only (per vehicle type).
select `Vehicle Type`, `Booking Status`, round(avg(`Ride Distance`),2) from info where `Booking Status`="Success" group by `Vehicle Type`;

-- 15 Find the cancellation rate by location (Pickup Location).
select `Pickup Location`, round(sum(`Booking Status` <> "Success")*100/count(`Booking Status`),2)as cancellation_rate  from info group by `Pickup Location`;

-- 16 Identify customers who have cancelled more than 3 rides.
select `Customer ID`,count(`Booking Status`)as cancelled from info where `Booking Status`<> "Success" group by `Customer ID` order by cancelled desc limit 3;

-- 17 Find the average driver rating for each vehicle type, but only for completed rides.
select `Vehicle Type`,round(avg(`Driver Ratings`),2) from info where `Booking Status` = "Success" group by `Vehicle Type`;

-- 18 Calculate total revenue generated per pickup location.
select `Pickup Location`,sum(`Booking Value`) from info group by `Pickup Location`;

-- 19 Find the peak booking hour (hour with highest ride count).
select hour(time),count(`Booking ID`) from info  group by hour(time)  order by count(`Booking ID`) desc limit 1;

-- 20 Find repeat customers (customers with more than 5 bookings).
select `Customer ID`,count(`Booking ID`)as booking from info group by`Customer ID` order by booking desc  ;
