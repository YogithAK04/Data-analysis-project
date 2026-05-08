-- View Complete Dataset
SELECT * FROM food_delivery_analysis.cleaned_food_delivery_data;

-- Preview First 5 Rows
SELECT * 
FROM cleaned_food_delivery_data
LIMIT 5;

-- Average Delivery Time
select round(avg(`time_taken(min)`),2) as average_delivery_time 
from cleaned_food_delivery_data;

-- Traffic Density vs Delivery Time
select road_traffic_density,round(avg(`time_taken(min)`),2) as avg_delivery_time
from cleaned_food_delivery_data
group by Road_traffic_density;

-- Festival Impact on Delivery Time
select festival,round(avg(`time_taken(min)`),2) as avg_delivery_time
from cleaned_food_delivery_data
group by festival;

-- Top Cities with Highest Delivery Time
select city,round(avg(`time_taken(min)`),2) as highest_avg_delivery_time
from cleaned_food_delivery_data
group by city
order by highest_avg_delivery_time desc limit 3;

-- Orders Taking More Than 50 Minutes
select Delivery_person_ID,City,Road_traffic_density,`Time_taken(min)`
from cleaned_food_delivery_data
where `Time_taken(min)`>50;

-- Weather Condition vs Delivery Time
select Weatherconditions,round(avg(`time_taken(min)`),2) as avg_delivery_time
from cleaned_food_delivery_data
group by Weatherconditions
order by avg_delivery_time desc;

-- Vehicle Condition vs Delivery Time
select Vehicle_condition,round(avg(`time_taken(min)`),2) as avg_delivery_time
from cleaned_food_delivery_data
group by Vehicle_condition
order by avg_delivery_time desc;

-- Multiple Deliveries vs Delivery Time
select multiple_deliveries,round(avg(`time_taken(min)`),2) as avg_delivery_time
from cleaned_food_delivery_data
group by multiple_deliveries
order by multiple_deliveries;