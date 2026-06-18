Project Overview
This project analyzes a ride-sharing dataset using SQL Server to uncover insights related to customer behavior, driver performance, operational efficiency, and revenue generation. The goal is to transform raw trip-level data into actionable insights that can support better decision-making and service optimization.

Objective
The main objectives of this project are:
Clean and validate ride-sharing data for analysis
Identify and remove duplicate or inconsistent records
Analyze customer demand patterns across locations and time
Evaluate driver performance and efficiency
Understand the impact of external factors such as weather and traffic
Generate business insights to improve ride operations and customer experience

Tools Used
SQL Server (SSMS)
SQL (Data Analysis & Querying)
Dataset Description

The dataset contains ride-level transactional data with the following key attributes:
Ride_sharing – main fact table containing trip details
Includes information on ride time, duration, fare, status, and ratings
Customer details such as user type and payment method
Driver attributes such as experience and ratings
Operational factors like traffic level, weather condition, and surge pricing
Data Cleaning & Preparation

Key data preparation steps included:
Identifying and removing duplicate Ride_ID records
Validating ride status consistency (Completed, Cancelled, No-show)
Ensuring correct data types for date and numeric fields
Checking for missing or inconsistent values
Verifying data integrity across ride attributes


This analysis is based on a single fact table structure:
Ride_sharing 
Contains all ride transactions including foreign keys and operational attributes such as:
Ride_ID
Pickup_Location
Dropoff_Location
Driver_ID
Customer attributes
Ride duration, fare, ratings, and status
Key Business Analysis

The following areas were explored:
Ride demand patterns by location (pickup and dropoff trends)
Weekday vs weekend ride distribution
Most preferred vehicle types
Driver performance and rating distribution
Impact of driver experience on completion rate and customer satisfaction
Average ride duration across drivers, locations, and traffic levels
Revenue analysis by user type and surge pricing
Cancellation and no-show rate analysis
Payment method usage and revenue contribution
Impact of weather conditions on ride duration and ratings
Effect of traffic levels on ride duration and fare amounts

Key Insights
Certain pickup and dropoff locations consistently generated higher ride volumes
Weekends showed different demand patterns compared to weekdays
Driver experience positively influenced ride completion rates and customer ratings
Surge pricing significantly increased total revenue per ride
Cancellations and no-shows contributed a notable share of lost trips
Weather and traffic conditions had measurable effects on ride duration and customer satisfaction
A small number of payment methods dominated transaction usage