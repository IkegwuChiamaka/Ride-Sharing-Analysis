--DATA EXPLORATION
SELECT * 
FROM Ride_sharing

--Checking for duplicates
SELECT *
FROM (
	SELECT 
		Ride_ID,
		COUNT(*) OVER(PARTITION BY Ride_ID) Check_pk
	FROM ride_sharing) t
WHERE Check_pk>1;


--BUSINESS ANALYSIS
--Customer Behavior & Preferences:
--most popular pickup and drop off location
SELECT 
	Pickup_Location,
	COUNT(*) Total_Ride
FROM 
	ride_sharing
GROUP BY 
	Pickup_Location
ORDER BY 
	Total_Ride DESC;

SELECT 
	Dropoff_Location,
	COUNT(*) Total_Ride
FROM 
	ride_sharing
GROUP BY 
	Dropoff_Location
ORDER BY 
	Total_Ride DESC;

--Weekdays vs weekend ride demand impact
SELECT
	CASE
		WHEN DATENAME(WEEKDAY,Ride_DateTime) IN ('Saturday','Sunday') THEN 'Weekend'
		ELSE 'Weekday'
	END AS Day_Type,
	COUNT(*) Total_Rides
FROM 
	ride_sharing
GROUP BY
	CASE
		WHEN DATENAME(WEEKDAY,Ride_DateTime) IN ('Saturday','Sunday') THEN 'Weekend'
	ELSE 'Weekday'
	END;

--Most preferred vehicle type
SELECT 
	Vehicle_Type,
	COUNT(*) Total_Ride
FROM 
	ride_sharing
GROUP BY 
	Vehicle_Type
ORDER BY Total_Ride DESC;

--Driver Performance & Efficiency:
--Drivers that have the highest and lowest rating 
SELECT
	Driver_ID,
	Driver_Rating
FROM 
	ride_sharing
WHERE 
	Driver_Rating=(
		SELECT 
			MAX(Driver_Rating) 
		FROM 
			ride_sharing
);

SELECT 
	Driver_ID,
	Driver_Rating
FROM 
	ride_sharing
WHERE Driver_Rating = (
		SELECT 
			MIN(Driver_Rating)
		FROM 
			ride_sharing
);

--How does driver experience impact ride completion and customer rating 
SELECT
    Driver_Experience_Years,
    COUNT(*) Total_Rides,
    SUM(
		CASE 
			WHEN Ride_Status = 'Completed' THEN 1 ELSE 0 END) Completed_Rides,
    CAST(SUM(
		CASE 
			WHEN Ride_Status = 'Completed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(5,2)) Completion_Rate,
    AVG(User_Rating) Avg_Customer_Rating
FROM 
	ride_sharing
GROUP BY 
	Driver_Experience_Years
ORDER BY 
	Driver_Experience_Years;

--Average ride duration per driver and how it vary by location and traffice
SELECT
    Driver_ID,
    Pickup_Location,
    Traffic_Level,
    AVG(Ride_Duration_min) Avg_Ride_Duration,
    COUNT(*) AS Total_Rides
FROM 
	ride_sharing
GROUP BY
    Driver_ID,
    Pickup_Location,
    Traffic_Level
ORDER BY 
	Avg_Ride_Duration DESC;

--Operational & Financial Insights:
--Average fare amount per ride type
SELECT
	User_Type,
	AVG(Fare_Amount) Avg_amount
FROM 
	ride_sharing
GROUP BY 
	User_Type
ORDER BY 
	Avg_amount DESC;

--How does surge pricing affect fare and total revenue
SELECT 
	Surge_Pricing,
	ROUND(AVG(Fare_Amount),2) Avg_fare,
	ROUND(SUM(Fare_Amount),2) Total_revenue
FROM 
	ride_sharing
GROUP BY 
	Surge_Pricing;

--What is the cancellation rate (No-show rides vs. Completed rides)
SELECT
    COUNT(*) Total_Rides,
    SUM(CASE 
			WHEN Ride_Status = 'Completed' THEN 1 ELSE 0 END) Completed_Rides,
    SUM(CASE 
			WHEN Ride_Status IN ('Cancelled', 'No-show') THEN 1 ELSE 0 END) Cancelled_NoShow_Rides,
    CAST(
        SUM(CASE 
			WHEN Ride_Status IN ('Cancelled', 'No-show') THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) Cancellation_Rate
FROM 
	ride_sharing;


--Which payment method are commoonly used
SELECT 
	Payment_Method,
	COUNT(*) Total_transactions,
	ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) Payment_method_Percentage,
    ROUND(SUM(Fare_Amount), 2) Total_Revenue
FROM 
	ride_sharing
GROUP BY 
	Payment_Method
ORDER BY 
	Total_transactions DESC;

--External Factors Impacting Rides:
--How weather condition (Rainy, Snowy, Foggy) impact ride duration and customer ratings
SELECT
    Weather_Condition,
    COUNT(*) AS Total_Rides,
    AVG(Ride_Duration_min) Avg_Ride_Duration,
    AVG(User_Rating) Avg_Customer_Rating
FROM 
	ride_sharing
GROUP BY 
	Weather_Condition
ORDER BY 
	Avg_Ride_Duration DESC;

--Effect of traffic level (Low, Medium, High) on ride duration and fare amounts
SELECT 
	Traffic_Level,
	COUNT(*) Total_ride,
	AVG(Ride_Duration_min) Avg_Ride_Duration,
	AVG(Fare_Amount) Avg_fare_amount,
	SUM(Fare_Amount) Total_revenue
FROM 
	ride_sharing
GROUP BY 
	Traffic_Level;