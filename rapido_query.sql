use ola;
-- 1. Retrieve all successful bookings:
create view successful_booking as 
select * from booking where Booking_Status ="success";
-- 2. Find the average ride distance for each vehicle type:
create view avg_distanc as
select Vehicle_Type,avg(Ride_Distance) from booking group by Vehicle_Type;
-- 3. Get the total number of cancelled rides by customers:
create view  NO_Ride_cancle_By_Customer as
select count(Canceled_Rides_by_Customer) from booking where Canceled_Rides_by_Customer is not null;

-- 4. List the top 5 customers who booked the highest number of rides:
create view top_booking_cx as
select Customer_ID, count(Booking_ID) as top_cx from booking 
group by Customer_ID order by top_cx desc limit 5;

-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
SELECT COUNT(*) FROM booking WHERE canceled_Rides_by_Driver = 'Personal & Car related issue';


-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
select max(Driver_Ratings), min(Driver_Ratings) from booking where Vehicle_Type="Prime Sedan";


-- 7. Retrieve all rides where payment was made using UPI:
select * from booking where Payment_Method="UPI";


-- 8. Find the average customer rating per vehicle type:
select Vehicle_Type, avg(Driver_Ratings)from booking group by Vehicle_Type;


-- 9. Calculate the total booking value of rides completed successfully:
select sum(Booking_Value) as Total_Value from booking where Booking_Status="Success";

-- 10. List all incomplete rides along with the reason:
select Booking_ID,Incomplete_Rides_Reason from Booking where Incomplete_Rides= "yes";


