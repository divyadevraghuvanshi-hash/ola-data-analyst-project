
Use ola;

-- Create View Successful_Bookings as
-- SELECT * FROM bookings WHERE Booking_Status= 'Completed';
-- create view ride_distance_for_all_vehicles as
-- SELECT Vehicle_Type, AVG(Ride_Distance) as avg_distance
-- FROM bookings
-- GROUP BY Vehicle_Type;
-- Create view Cancelled_Rides_by_Customer as
-- SELECT COUNT(*) FROM bookings WHERE Cancelled_Rides_by_Customer=1;
-- CREATE VIEW top_5_customers as
-- SELECT Customer_ID, COUNT(Booking_ID) as Total_rides
-- FROM bookings GROUP BY Customer_ID ORDER BY Total_rides DESC LIMIT 5;
-- CREATE VIEW Rides_cancelled_by_drivers_personal_car_issues as
-- SELECT COUNT(*) FROM bookings WHERE Driver_Cancellation_Reason='Personal & Car related issues';
-- CREATE VIEW max_min_driver_rating AS
-- SELECT MAX(Driver_Ratings) as max_rating, MIN(Driver_Ratings) as min_rating FROM bookings
-- WHERE Vehicle_type ='Premier Sedan';
-- CREATE VIEW avg_cust_rating_per_vech_type as 
-- SELECT Vehicle_Type, AVG(Customer_Rating) as avg_rating
-- FROM bookings GROUP BY Vehicle_Type;
-- CREATE VIEW incomplete_rides_reason as
-- SELECT Booking_ID,Incomplete_Rides_Reason FROM bookings
-- WHERE Incomplete_Rides=1;
-- CREATE VIEW total_successfull_ride_value as
-- SELECT SUM(Booking_Value) as total_successfull_ride_value
-- FROM bookings WHERE Booking_Status='Completed';

-- 1. Retrieve all successful bookings:
SELECT * FROM Successful_Bookings;

-- 2. Find the average ride distance for each vehicle type:
SELECT * FROM ride_distance_for_all_vehicles;

-- 3. Get the total number of cancelled rides by customers:
SELECT * FROM Cancelled_Rides_by_Customer;

-- 4. List the top 5 customers who booked the highest number of rides:
SELECT * FROM top_5_customers;

-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
SELECT * FROM rides_cancelled_by_drivers_personal_car_issues;

-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
SELECT * FROM max_min_driver_rating;

-- 7. Retrieve all rides where payment was made using UPI:
SELECT * FROM bookings WHERE Payment_Method = 'UPI';

-- 8. Find the average customer rating per vehicle type:
SELECT * FROM avg_cust_rating_per_vech_type;

-- 9. Calculate the total booking value of rides completed successfully:
SELECT * FROM total_successfull_ride_value;

-- 10. List all incomplete rides along with the reason:
SELECT * FROM incomplete_rides_reason;
